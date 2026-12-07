"""Offline regression tests: temporary configs only; no Nginx, Docker or ACME calls."""
import contextlib
import io
import json
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tempfile
import unittest
from unittest import mock

SCRIPT = Path(__file__).resolve().parents[1] / 'openworld-api-https.sh'
SOURCE = SCRIPT.read_text(encoding='utf-8')
ENGINE = SOURCE.split("<<'SITE_PY'\n", 1)[1].split('\nSITE_PY\n', 1)[0]
LIBRARY = ENGINE.split("\ntry:\n    if action == 'inspect':", 1)[0]
BASH = shutil.which('bash') or r'C:\Program Files\Git\bin\bash.exe'


class SiteTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix='openworld-https-site-test-')
        self.base = Path(self.temp.name).resolve()
        assert self.base.parent == Path(tempfile.gettempdir()).resolve()
        self.addCleanup(self.temp.cleanup)
        self.root = self.base / 'vhost'
        self.root.mkdir()
        self.backup = self.base / 'backup'
        self.backup.mkdir()
        self.managed = self.root / '00-openworld-api-https.conf'
        self.plan = self.base / 'plan.json'
        self.dump = self.base / 'nginx-dump.txt'
        self.files = []
        self.engine = {}
        self.configure()

    def configure(self, host='api.example.test', mode='domain'):
        argv = ['site-helper', 'inspect', str(self.dump), str(self.managed), host,
                mode, str(self.plan), str(self.backup)]
        with mock.patch.object(sys, 'argv', argv):
            exec(compile(LIBRARY, '<embedded-site-helper>', 'exec'), self.engine)

    def add(self, name, content):
        path = self.root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(content.encode('utf-8'))
        self.files.append(path)
        return path

    def inspect(self):
        self.dump.write_text(''.join(f'# configuration file {p}:\n{p.read_text()}\n'
                                     for p in self.files), encoding='utf-8')
        with contextlib.redirect_stdout(io.StringIO()):
            return self.engine['inspect']()

    def call(self, name):
        with contextlib.redirect_stdout(io.StringIO()):
            return self.engine[name]()

    def test_domain_takeover_and_restore(self):
        old = self.add('api.conf', 'server { listen 80; listen 443 ssl; server_name api.example.test; location / { return 200; } }')
        original = old.read_bytes()
        self.assertEqual(self.inspect(), 10)
        self.assertEqual(old.read_bytes(), original)
        self.call('apply')
        self.assertNotIn('server_name', old.read_text())
        self.assertEqual((self.backup / 'conflicts/000.conf').read_bytes(), original)
        self.call('restore')
        self.assertEqual(old.read_bytes(), original)
        self.call('restore')

    def test_ip_takeover(self):
        self.configure('203.0.113.7', 'ip')
        old = self.add('ip.conf', 'server { listen 80; server_name 203.0.113.7; }')
        self.assertEqual(self.inspect(), 10)
        self.call('apply')
        self.assertNotIn('server {', old.read_text())

    def test_shared_alias_and_unrelated_block_preserved(self):
        tail = 'server { listen 443 ssl; server_name voice.example.test; location / { proxy_pass http://127.0.0.1:10053; } }'
        old = self.add('shared.conf', 'server { listen 443 ssl; server_name "API.EXAMPLE.TEST." other.example.test; }\n' + tail)
        self.assertEqual(self.inspect(), 10)
        self.call('apply')
        content = old.read_text()
        self.assertIn('server_name other.example.test;', content)
        self.assertTrue(content.endswith(tail))
        self.assertNotIn('API.EXAMPLE.TEST.', content)

    def test_other_https_domain_does_not_block(self):
        old = self.add('voice.conf', 'server { listen 443 ssl default_server; server_name voice.example.test; }')
        raw = old.read_bytes()
        self.assertEqual(self.inspect(), 0)
        self.call('apply')
        self.assertEqual(old.read_bytes(), raw)
        self.assertFalse((self.backup / 'conflicts').exists())

    def test_ip_default_takeover_preserves_other_domain(self):
        self.configure('203.0.113.7', 'ip')
        old = self.add('voice.conf', 'server { listen 443 ssl default_server; server_name voice.example.test; }')
        self.assertEqual(self.inspect(), 10)
        self.call('apply')
        self.assertNotIn('default_server', old.read_text())
        self.assertIn('server_name voice.example.test;', old.read_text())

    def test_comments_strings_variables_and_regex(self):
        preserved = 'map $uri $test { default "};#"; }\nserver { listen 443 ssl; server_name "~^voice[0-9]{1,3}\\.test$"; return 200 "${uri};#}"; }'
        old = self.add('syntax.conf', '# server_name api.example.test;\n' + preserved + '\nserver { listen 80; server_name api.example.test; }')
        self.assertEqual(self.inspect(), 10)
        self.call('apply')
        self.assertIn(preserved, old.read_text())

    def test_wildcard_kept_for_other_names(self):
        old = self.add('wild.conf', 'server { listen 443 ssl; server_name *.example.test .example.test; }')
        raw = old.read_bytes()
        self.assertEqual(self.inspect(), 0)
        self.call('apply')
        self.assertEqual(old.read_bytes(), raw)

    def test_same_host_other_port_preserved(self):
        old = self.add('voice.conf', 'server { listen 10053; server_name api.example.test; }')
        raw = old.read_bytes()
        self.assertEqual(self.inspect(), 0)
        self.call('apply')
        self.assertEqual(old.read_bytes(), raw)

    def test_mixed_ports_require_manual_split(self):
        old = self.add('mixed.conf', 'server { listen 80; listen 10053; server_name api.example.test; }')
        raw = old.read_bytes()
        self.assertEqual(self.inspect(), 10)
        with self.assertRaisesRegex(ValueError, '不可自动覆盖'):
            self.call('validate')
        self.assertEqual(old.read_bytes(), raw)

    def test_reserved_output_file_is_backed_up(self):
        self.managed.write_text('server { listen 80; server_name unrelated.test; }', encoding='utf-8')
        raw = self.managed.read_bytes()
        self.assertEqual(self.inspect(), 10)
        self.call('apply')
        self.assertEqual((self.backup / 'conflicts/000.conf').read_bytes(), raw)
        self.call('restore')
        self.assertEqual(self.managed.read_bytes(), raw)

    def test_existing_owned_site_not_reported_as_conflict(self):
        self.add(self.managed.name, '# OpenWorld API HTTPS managed v1\nserver { listen 443 ssl default_server; server_name api.example.test; }')
        self.assertEqual(self.inspect(), 0)

    def test_include_fragment_not_rewritten(self):
        old = self.add('fragment.conf', 'server_name api.example.test;')
        raw = old.read_bytes()
        self.assertEqual(self.inspect(), 10)
        with self.assertRaises(ValueError):
            self.call('apply')
        self.assertEqual(old.read_bytes(), raw)

    def test_main_configuration_not_rewritten(self):
        old = self.base / 'nginx.conf'
        old.write_text('http { server { listen 80; server_name api.example.test; } }', encoding='utf-8')
        self.files.append(old)
        self.assertEqual(self.inspect(), 10)
        with self.assertRaises(ValueError):
            self.call('validate')

    def test_specific_interface_requires_review(self):
        self.add('other.conf', 'server { listen 192.0.2.8:443 ssl; server_name other.test; }')
        self.assertEqual(self.inspect(), 10)
        with self.assertRaises(ValueError):
            self.call('validate')

    def test_symlink_not_rewritten(self):
        target = self.base / 'target.conf'
        target.write_text('server { listen 80; server_name api.example.test; }', encoding='utf-8')
        link = self.root / 'linked.conf'
        try:
            link.symlink_to(target)
        except OSError as error:
            self.skipTest(str(error))
        self.files.append(link)
        self.assertEqual(self.inspect(), 10)
        with self.assertRaises(ValueError):
            self.call('validate')

    def test_change_after_confirmation_is_rejected(self):
        old = self.add('api.conf', 'server { listen 80; server_name api.example.test; }')
        self.assertEqual(self.inspect(), 10)
        old.write_text('# concurrent admin edit\n', encoding='utf-8')
        with self.assertRaisesRegex(ValueError, '配置已变化'):
            self.call('apply')
        self.assertEqual(old.read_text(), '# concurrent admin edit\n')

    def test_partial_write_failure_restores_all_originals(self):
        paths = [self.add(f'{i}.conf', f'server {{ listen {port}; server_name api.example.test; }}')
                 for i, port in enumerate([80, 443])]
        originals = [p.read_bytes() for p in paths]
        self.assertEqual(self.inspect(), 10)
        real_write = self.engine['atomic_write']
        calls = []
        def fail_second(*args):
            calls.append(args[0])
            if len(calls) == 2:
                raise OSError('simulated disk failure')
            real_write(*args)
        with mock.patch.dict(self.engine, atomic_write=fail_second):
            with self.assertRaises(OSError):
                self.call('apply')
        self.call('restore')
        self.assertEqual([p.read_bytes() for p in paths], originals)

    def test_external_edit_during_rollback_is_preserved(self):
        old = self.add('api.conf', 'server { listen 80; server_name api.example.test; }')
        self.inspect()
        self.call('apply')
        old.write_text('# edit by another administrator\n', encoding='utf-8')
        with self.assertRaisesRegex(ValueError, '其他程序改动'):
            self.call('restore')
        self.assertIn('another administrator', old.read_text())

    def test_corrupt_backup_rejected(self):
        old = self.add('api.conf', 'server { listen 80; server_name api.example.test; }')
        self.inspect()
        self.call('apply')
        after = old.read_bytes()
        (self.backup / 'conflicts/000.conf').write_bytes(b'corrupt')
        with self.assertRaisesRegex(ValueError, '备份损坏'):
            self.call('restore')
        self.assertEqual(old.read_bytes(), after)

    def test_original_metadata_recorded(self):
        old = self.add('api.conf', 'server { listen 80; server_name api.example.test; }')
        original = old.stat()
        self.inspect()
        self.call('apply')
        entry = json.loads((self.backup / 'conflicts/manifest.json').read_text())['files'][0]
        self.assertEqual(entry['metadata'], dict(mode=original.st_mode, uid=original.st_uid, gid=original.st_gid))

    def test_embedded_cli_exit_codes(self):
        self.add('api.conf', 'server { listen 80; server_name api.example.test; }')
        self.inspect()
        result = subprocess.run([sys.executable, '-c', ENGINE, 'inspect', str(self.dump), str(self.managed),
                                 'api.example.test', 'domain', str(self.plan), str(self.backup)],
                                capture_output=True)
        self.assertEqual(result.returncode, 10, result.stderr)

    def cleanup_fixture(self, external_edit=False, terminate=False):
        old = self.add('api.conf', 'server { listen 80; server_name api.example.test; }')
        original = old.read_bytes()
        managed_original = b'server { listen 443 ssl; server_name old.example.test; }'
        self.managed.write_bytes(managed_original)
        (self.backup / self.managed.name).write_bytes(managed_original)
        self.inspect()
        self.call('apply')
        self.managed.write_text('# OpenWorld API HTTPS managed v1\n# generated replacement\n', encoding='utf-8')
        if external_edit:
            old.write_text('# external edit\n', encoding='utf-8')
        prefix = SOURCE.split('[[ ${1:-} != --help ]]', 1)[0]
        settings = {'SITE': self.managed, 'BACKUP': self.backup, 'DUMP': self.dump,
                    'CONFLICT_PLAN': self.plan, 'RENEW': self.base / 'renew.sh',
                    'SERVICE': self.base / 'renew.service', 'TIMER': self.base / 'renew.timer',
                    'STAMP': self.base / 'renew.stamp'}
        harness = self.base / 'cleanup-fixture.sh'
        body = prefix + '\n'
        for name, path in settings.items():
            assert self.base in path.resolve().parents
            body += name + '=' + shlex.quote(path.as_posix()) + '\n'
        body += 'PUBLIC_HOST=api.example.test\nMODE=domain\nARMED=1\nSTAGE=fixture-failure\n'
        body += 'systemctl() { :; }\nrm() { :; }\nnginx_reload() { printf "NGINX_RELOAD_CALLED\\n"; }\n'
        body += 'python3() { ' + shlex.quote(Path(sys.executable).as_posix()) + ' "$@"; }\n'
        body += 'start_run_log\n' + ('kill -TERM "$$"\n' if terminate else 'exit 37\n')
        harness.write_text(body, encoding='utf-8', newline='\n')
        result = subprocess.run([BASH, harness.as_posix()], capture_output=True, timeout=15)
        expected_status = 143 if terminate else 37
        self.assertEqual(result.returncode, expected_status, result.stderr)
        self.assertEqual(self.managed.read_bytes(), managed_original)
        logs = list(self.base.glob('openworld-api-https-*.log'))
        self.assertEqual(len(logs), 1)
        log = logs[0].read_text(encoding='utf-8')
        self.assertIn(f'退出码：{expected_status}', log)
        if external_edit:
            self.assertNotIn('NGINX_RELOAD_CALLED', log)
            self.assertIn('未重载 Nginx', log)
            self.assertEqual(old.read_text(), '# external edit\n')
        else:
            self.assertIn('NGINX_RELOAD_CALLED', log)
            self.assertIn('原站点配置已恢复', log)
            self.assertEqual(old.read_bytes(), original)

    def test_cleanup_restores_site_then_logs_failure(self):
        self.cleanup_fixture()

    def test_cleanup_does_not_reload_after_incomplete_restore(self):
        self.cleanup_fixture(external_edit=True)

    def test_cleanup_logs_termination_signal(self):
        self.cleanup_fixture(terminate=True)


class ShellTests(unittest.TestCase):
    def run_shell(self, code, stdin=''):
        return subprocess.run([BASH, '-c', code], input=stdin.encode(), capture_output=True, timeout=15)

    def menu(self, stdin, interactive=True):
        trim = SOURCE.split('trim_input() {', 1)[1].split('\nvalid_public_ipv4()', 1)[0]
        helpers = SOURCE.split('# BEGIN SITE CONFLICT HELPERS\n', 1)[1].split('site_conflicts() {', 1)[0]
        code = 'set -Eeuo pipefail\nsay() { printf "%s\\n" "$*"; }\ndie() { printf "%s\\n" "$*" >&2; exit 1; }\n'
        code += 'trim_input() {' + trim + '\n' + helpers
        if interactive:
            code += '\ninteractive_input() { return 0; }\n'
        return self.run_shell(code + '\nconfirm_site_override\nprintf "OVERRIDE_ALLOWED\\n"', stdin)

    def test_menu_confirm(self):
        result = self.menu('1\n')
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn(b'OVERRIDE_ALLOWED', result.stdout)

    def test_menu_stop_blank_and_eof(self):
        for value in ['2\n', '\n', '']:
            with self.subTest(value=value):
                result = self.menu(value)
                self.assertNotEqual(result.returncode, 0)
                self.assertNotIn(b'OVERRIDE_ALLOWED', result.stdout)

    def test_menu_invalid_then_confirm(self):
        result = self.menu('bad\n 1 \n')
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn(b'OVERRIDE_ALLOWED', result.stdout)

    def test_noninteractive_confirmation_rejected(self):
        result = self.menu('1\n', interactive=False)
        self.assertNotEqual(result.returncode, 0)
        self.assertNotIn(b'OVERRIDE_ALLOWED', result.stdout)

    def test_log_location_output_and_unique_names(self):
        with tempfile.TemporaryDirectory(prefix='openworld-https-log-test-') as name:
            root = Path(name).resolve()
            assert root.parent == Path(tempfile.gettempdir()).resolve()
            scripts = root / 'folder with spaces'
            scripts.mkdir()
            path = scripts / 'sample.sh'
            helpers = SOURCE.split('# BEGIN RUN LOG HELPERS\n', 1)[1].split('# END RUN LOG HELPERS', 1)[0]
            code = 'set -Eeuo pipefail\nLOG_FILE=""\nLOG_PID=""\nSTAGE="fixture"\n'
            code += 'say() { printf "%s\\n" "$*"; }\ndie() { printf "%s\\n" "$*" >&2; exit 1; }\n'
            code += helpers + '\nstart_run_log\nprintf "stdout-fixture\\n"\nprintf "stderr-fixture\\n" >&2\nfinish_run_log 7\n'
            path.write_text(code, encoding='utf-8', newline='\n')
            for _ in range(2):
                result = subprocess.run([BASH, path.as_posix()], cwd=root, capture_output=True, timeout=15)
                self.assertEqual(result.returncode, 0, result.stderr)
            logs = list(scripts.glob('openworld-api-https-*.log'))
            self.assertEqual(len(logs), 2)
            self.assertFalse(list(root.glob('*.log')))
            for log in logs:
                content = log.read_text(encoding='utf-8')
                self.assertIn('stdout-fixture', content)
                self.assertIn('stderr-fixture', content)
                self.assertIn('退出码：7', content)
                if os.name != 'nt':
                    self.assertEqual(log.stat().st_mode & 0o777, 0o600)


if __name__ == '__main__':
    unittest.main(verbosity=2)

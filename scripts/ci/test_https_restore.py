"""Offline removal fixtures. Only synthetic files under one temporary root;
never invokes Nginx, systemctl, Docker, ACME or the script's deployment entry.
"""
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
ENGINE = SOURCE.split("<<'RESTORE_PY'\n", 1)[1].split('\nRESTORE_PY\n', 1)[0]
LIBRARY = ENGINE.split("\ntry:\n    if action == 'record':", 1)[0]
BASH = shutil.which('bash') or r'C:\Program Files\Git\bin\bash.exe'
MARKER = '# OpenWorld API HTTPS managed v1\n'


class RestoreTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix='openworld-https-restore-test-')
        self.root = Path(self.temp.name).resolve()
        assert self.root.parent == Path(tempfile.gettempdir()).resolve()
        self.addCleanup(self.temp.cleanup)
        self.base = self.root/'https'
        self.web = self.root/'web'
        self.site = self.root/'vhosts'/'00-openworld-api-https.conf'
        self.service = self.root/'units'/'openworld-api-cert-renew.service'
        self.timer = self.root/'units'/'openworld-api-cert-renew.timer'
        self.stamp = self.root/'state'/'stamp-openworld-api-cert-renew.timer'
        self.plan = self.root/'plan.json'
        self.dump = self.root/'dump.txt'
        self.archive = self.root/'insurance'
        self.archive.mkdir()
        for p in (self.site, self.service, self.stamp):
            p.parent.mkdir(exist_ok=True)
        for p in (self.base, self.web):
            p.mkdir()
            (p/'.owner').write_text(MARKER[2:])
        (self.base/'backups').mkdir()
        self.number = 0
        self.engine = {}
        self.configure()

    def configure(self, mode='ip', backup=None, existed=False):
        self.mode = mode
        self.backup = backup or self.base/'backups'/'20261207-000001-AbCdEf'
        args = ['restore', 'plan', mode, str(self.site), str(self.base), str(self.web),
                str(self.service), str(self.timer), str(self.plan), str(self.archive),
                str(self.backup), 'api.example.test', str(int(existed)), str(int(existed)),
                str(self.dump), str(self.stamp)]
        with mock.patch.object(sys, 'argv', args):
            exec(compile(LIBRARY, '<embedded-restore-helper>', 'exec'), self.engine)

    def call(self, name):
        with contextlib.redirect_stdout(io.StringIO()) as out:
            self.engine[name]()
        return out.getvalue()

    def save_before(self, version=7, mode='ip'):
        self.number += 1
        backup = self.base/'backups'/f'20261207-0000{self.number:02d}-AbCdEf'
        backup.mkdir()
        paths = (self.site, self.service, self.timer, self.stamp, self.base/'renew.sh')
        for p in paths:
            if p.exists():
                shutil.copy2(p, backup/p.name)
        self.configure(mode, backup, self.number > 1)
        if version == 7:
            self.call('record')
        return backup

    def install(self, mode='ip', version=7):
        self.save_before(version, mode)
        self.site.write_text(MARKER + f'server {{ ssl_certificate {self.base.as_posix()}/certbot/live/openworld-api-{mode}-0123456789abcdef/fullchain.pem; }}\n')
        self.service.write_text(MARKER+'ExecStart=fixture\n')
        self.timer.write_text(MARKER+'OnCalendar=fixture\n')
        self.stamp.write_bytes(b'')
        (self.base/'renew.sh').write_text(MARKER+f'CERT_NAME=openworld-api-{mode}-0123456789abcdef\n')
        if version == 7:
            self.call('complete')

    def conflict(self, path, old, new):
        folder = self.backup/'conflicts'
        folder.mkdir(exist_ok=True)
        original = folder/'000.conf'
        original.write_bytes(old)
        state = self.engine['capture'](original)
        (folder/'manifest.json').write_text(json.dumps({'files': [dict(
            path=str(path), backup=str(original), sha256=state['sha256'],
            after_sha256=self.engine['digest'](new),
            metadata={k: state[k] for k in ('mode', 'uid', 'gid')})]}))
        path.write_bytes(new)

    def remove(self):
        self.call('plan')
        self.call('snapshot')
        self.call('apply')
        self.dump.write_text('server { listen 80; }')
        self.call('references')
        self.call('purge')
        self.call('verify')

    def test_ip_restores_original_site_and_removes_own_resources(self):
        original = b'server { listen 80; server_name original.test; }'
        self.site.write_bytes(original)
        self.install()
        self.remove()
        self.assertEqual(self.site.read_bytes(), original)
        for p in (self.base, self.web, self.service, self.timer, self.stamp):
            self.assertFalse(p.exists(), p)
        self.assertTrue((self.archive/'READY').exists())
        self.assertIn('无需清除', self.call('plan'))

    def test_domain_and_switch_history_restore_initial_baseline(self):
        old = self.site.parent/'old.conf'
        old.write_bytes(b'initial')
        self.install(mode='ip')
        self.conflict(old, b'initial', b'first change')
        self.install(mode='domain')
        self.conflict(old, b'first change', b'second change')
        self.remove()
        self.assertEqual(old.read_bytes(), b'initial')
        self.assertFalse(self.site.exists())

    def test_legacy_v6_conflicts_restored(self):
        self.install(version=6)
        old = self.site.parent/'old.conf'
        self.conflict(old, b'original', b'changed')
        self.remove()
        self.assertEqual(old.read_bytes(), b'original')

    def test_legacy_v4_flat_backup_restored(self):
        self.install(version=4)
        self.remove()
        self.assertFalse(self.site.exists())

    def test_wrong_mode_does_not_change_files(self):
        self.install()
        before = self.site.read_bytes()
        self.configure('domain')
        with self.assertRaisesRegex(ValueError, '所选类型'):
            self.call('plan')
        self.assertEqual(self.site.read_bytes(), before)

    def test_missing_original_backup_stops(self):
        self.install()
        self.install()
        shutil.rmtree(self.base/'backups'/'20261207-000001-AbCdEf')
        with self.assertRaisesRegex(ValueError, '更早备份缺失'):
            self.call('plan')

    def test_corrupt_flat_backup_stops(self):
        self.site.write_bytes(b'original')
        self.install()
        (self.backup/self.site.name).write_bytes(b'corrupted')
        with self.assertRaisesRegex(ValueError, '快照与记录不符'):
            self.call('plan')

    def test_corrupt_conflict_backup_stops(self):
        self.install()
        self.conflict(self.site.parent/'old.conf', b'original', b'changed')
        (self.backup/'conflicts'/'000.conf').write_bytes(b'corrupted')
        with self.assertRaisesRegex(ValueError, '冲突备份损坏'):
            self.call('plan')

    def test_external_site_edit_stops(self):
        self.install()
        old = self.site.parent/'old.conf'
        self.conflict(old, b'original', b'changed')
        old.write_bytes(b'external edit')
        with self.assertRaisesRegex(ValueError, '再次编辑'):
            self.call('plan')
        self.assertEqual(old.read_bytes(), b'external edit')

    def test_managed_file_edit_detected_by_v7_receipt(self):
        self.install()
        self.site.write_text(self.site.read_text()+'# external edit\n')
        with self.assertRaisesRegex(ValueError, '管理文件已改变'):
            self.call('plan')

    def test_confirmation_drift_stops_snapshot(self):
        self.install()
        self.call('plan')
        self.timer.write_text('external edit')
        with self.assertRaisesRegex(ValueError, '确认后文件'):
            self.call('snapshot')
        self.assertFalse((self.archive/'READY').exists())

    def test_unknown_file_and_missing_owner_stop(self):
        self.install()
        extra = self.base/'another-app.db'
        extra.write_bytes(b'other project')
        with self.assertRaisesRegex(ValueError, '未知文件'):
            self.call('plan')
        extra.unlink()
        (self.web/'.owner').unlink()
        with self.assertRaisesRegex(ValueError, '所有权标记'):
            self.call('plan')

    def test_foreign_certificate_not_removed(self):
        self.install()
        foreign = self.base/'certbot'/'live'/'another-app.test'
        foreign.mkdir(parents=True)
        with self.assertRaisesRegex(ValueError, '其他项目证书'):
            self.call('plan')

    def test_backup_manifest_cannot_escape_vhosts(self):
        self.install()
        outside = self.root/'outside.conf'
        self.conflict(outside, b'original', b'changed')
        with self.assertRaisesRegex(ValueError, '路径越界'):
            self.call('plan')
        self.assertEqual(outside.read_bytes(), b'changed')

    def test_hardlink_rejected(self):
        self.install()
        os.link(self.timer, self.root/'linked')
        with self.assertRaisesRegex(ValueError, '硬链接'):
            self.call('plan')

    def test_external_symlink_rejected(self):
        self.install()
        target = self.root/'outside'
        target.write_bytes(b'keep')
        (self.base/'logs').mkdir()
        (self.base/'logs'/'external').symlink_to(target)
        with self.assertRaisesRegex(ValueError, '外部符号链接'):
            self.call('plan')

    def test_mount_rejected(self):
        self.install()
        real = os.path.ismount
        with mock.patch('os.path.ismount', side_effect=lambda p: Path(p)==self.base or real(p)):
            with self.assertRaisesRegex(ValueError, '挂载点'):
                self.call('plan')

    def test_nginx_certificate_reference_prevents_purge(self):
        self.install()
        self.call('plan')
        self.call('snapshot')
        self.call('apply')
        self.dump.write_text('ssl_certificate '+str(self.base)+'/certbot/live/other.pem;')
        with self.assertRaisesRegex(ValueError, '仍引用'):
            self.call('references')
        self.call('rollback')
        self.assertTrue(self.site.exists())

    def test_partial_apply_failure_can_rollback(self):
        self.install()
        self.call('plan')
        self.call('snapshot')
        original = self.engine['write']
        def fail_second(path, state, **kwargs):
            if path == self.service:
                raise OSError('injected failure')
            return original(path, state, **kwargs)
        with mock.patch.dict(self.engine, write=fail_second):
            with self.assertRaisesRegex(OSError, 'injected'):
                self.call('apply')
        self.call('rollback')
        self.assertTrue(self.site.exists())
        self.assertTrue(self.service.exists())

    def test_partial_purge_including_owner_can_rollback(self):
        self.install()
        self.call('plan')
        self.call('snapshot')
        self.call('apply')
        shutil.rmtree(self.web)
        (self.base/'.owner').unlink()
        (self.base/'renew.sh').unlink()
        self.call('rollback')
        self.assertTrue((self.base/'.owner').exists())
        self.assertTrue((self.web/'.owner').exists())

    def test_external_edit_during_rollback_is_preserved(self):
        self.install()
        self.call('plan')
        self.call('snapshot')
        self.call('apply')
        self.site.write_bytes(b'external edit')
        with self.assertRaisesRegex(ValueError, '外部编辑'):
            self.call('rollback')
        self.assertEqual(self.site.read_bytes(), b'external edit')

    def test_corrupt_insurance_copy_refuses_rollback(self):
        self.install()
        self.call('plan')
        self.call('snapshot')
        self.call('apply')
        (self.archive/'0'/'renew.sh').write_text('corrupt')
        with self.assertRaisesRegex(ValueError, '保险备份'):
            self.call('rollback')

    def test_certbot_relative_links_survive_rollback(self):
        self.install()
        name = 'openworld-api-ip-0123456789abcdef'
        live = self.base/'certbot'/'live'/name
        archive = self.base/'certbot'/'archive'/name
        live.mkdir(parents=True)
        archive.mkdir(parents=True)
        (archive/'cert1.pem').write_bytes(b'fixture certificate')
        (live/'cert.pem').symlink_to(os.path.join('..', '..', 'archive', name, 'cert1.pem'))
        self.call('plan')
        self.call('snapshot')
        self.call('apply')
        self.call('purge')
        self.call('rollback')
        self.assertTrue((live/'cert.pem').is_symlink())
        self.assertEqual((live/'cert.pem').read_bytes(), b'fixture certificate')

    def test_nested_vhost_backups_are_restored(self):
        self.install()
        old = self.site.parent/'nested'/'old.conf'
        old.parent.mkdir()
        self.conflict(old, b'original', b'changed')
        self.remove()
        self.assertEqual(old.read_bytes(), b'original')

    def shell_transaction(self, fail_nginx=False):
        self.install()
        prefix = SOURCE.split('[[ ${1:-} != --help ]]', 1)[0]
        # Substitute only the fixed systemd-existence/lock guards. All filesystem
        # targets are redirected to this test's temp root; every service/network
        # command is stubbed. No real Linux or Windows service can be touched.
        prefix = prefix.replace('[[ -d /run/systemd/system ]]', '[[ -d "$FIXTURE_SYSTEMD" ]]')
        prefix = prefix.replace('/run/lock/openworld-api-https.lock', (self.root/'lock').as_posix())
        nginx = self.root/'nginx-fixture.sh'
        nginx.write_text('#!/usr/bin/env bash\n[[ $1 != -T ]] || printf "server { listen 80; }\\n"\nexit 0\n', newline='\n')
        nginx.chmod(0o700)
        conf = self.root/'nginx.conf'
        conf.write_text('# fixture\n')
        values = dict(SITE=self.site, BASE=self.base, WEBROOT=self.web, RENEW=self.base/'renew.sh',
                      SERVICE=self.service, TIMER=self.timer, STAMP=self.stamp,
                      NGINX=nginx, NGINX_CONF=conf, FIXTURE_SYSTEMD=self.root)
        harness = self.root/'transaction.sh'
        body = prefix+'\n'
        for key, path in values.items():
            assert self.root == path or self.root in path.parents
            body += key+'='+shlex.quote(path.as_posix())+'\n'
        body += 'MODE=ip\nFIXTURE_ACTIVE=1\nFIXTURE_ENABLED=1\nFIXTURE_NGINX_CALLS=0\n'
        body += 'python3() { '+shlex.quote(Path(sys.executable).as_posix())+' "$@"; }\n'
        body += 'interactive_input() { return 0; }\nflock() { return 0; }\n'
        body += '''systemctl() {
    case "$1" in
        show) return 0 ;;
        is-enabled) [[ $FIXTURE_ENABLED == 1 ]] ;;
        is-active) [[ $* == *timer* && $FIXTURE_ACTIVE == 1 ]] ;;
        disable) FIXTURE_ENABLED=0; FIXTURE_ACTIVE=0 ;;
        enable) FIXTURE_ENABLED=1 ;;
        start) FIXTURE_ACTIVE=1 ;;
        stop|daemon-reload) return 0 ;;
        *) return 98 ;;
    esac
}
'''
        if fail_nginx:
            body += 'nginx_test() { ((FIXTURE_NGINX_CALLS+=1)); [[ $FIXTURE_NGINX_CALLS -gt 1 ]]; }\n'
        body += 'start_run_log\nrestore_deployment\n'
        harness.write_text(body, encoding='utf-8', newline='\n')
        result = subprocess.run([BASH, harness.as_posix()], input=b'1\n', capture_output=True, timeout=20)
        logs = list(self.root.glob('openworld-api-https-*.log'))
        self.assertEqual(len(logs), 1)
        return result, logs[0].read_text(encoding='utf-8')

    def test_shell_transaction_cleans_and_logs(self):
        result, log = self.shell_transaction()
        self.assertEqual(result.returncode, 0, result.stderr.decode(errors='replace')+log)
        self.assertIn('清除恢复完成', log)
        self.assertFalse(self.base.exists())
        self.assertFalse(self.timer.exists())
        self.assertEqual(len(list(self.root.glob('openworld-api-https-restore-*'))), 1)

    def test_shell_nginx_failure_restores_files_and_logs(self):
        result, log = self.shell_transaction(fail_nginx=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('正在恢复清除前现场', log)
        self.assertTrue(self.site.exists())
        self.assertTrue(self.timer.exists())
        self.assertTrue(self.base.exists())


class MenuTests(unittest.TestCase):
    def menu(self, inputs, confirm=True, tty=True):
        target = SOURCE.split('# BEGIN TARGET INPUT HELPERS\n')[1].split('# END TARGET INPUT HELPERS')[0]
        restore = SOURCE.split('# BEGIN RESTORE HELPERS\n')[1].split('# One embedded engine')[0]
        code = 'set -Eeuo pipefail\nMODE=""\nACTION=deploy\n'
        code += 'die() { printf "%s\\n" "$*"; exit 1; }\nsay() { :; }\n'
        code += target+restore+'\ninteractive_input() { '+('true' if tty else 'false')+'; }\n'
        code += 'detect_public_ipv4() { printf "UNEXPECTED_NETWORK"; exit 99; }\n'
        code += 'select_target_interactively\n'
        if confirm:
            code += 'confirm_restore\n'
        code += 'printf "RESULT:%s:%s\\n" "$ACTION" "$MODE"\n'
        return subprocess.run([BASH, '-c', code], input=inputs.encode(), capture_output=True, timeout=10)

    def test_restore_ip_and_domain_no_network(self):
        for selection, mode in [('1', 'ip'), ('2', 'domain')]:
            result = self.menu('3\n'+selection+'\n1\n')
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn(('RESULT:restore:'+mode).encode(), result.stdout)
            self.assertNotIn(b'UNEXPECTED_NETWORK', result.stdout)

    def test_submenu_blank_reprompts(self):
        result = self.menu('3\n\nbad\n2\n1\n')
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn(b'RESULT:restore:domain', result.stdout)

    def test_stop_eof_and_noninteractive_do_not_confirm(self):
        for inputs, tty in [('3\n1\n\n', True), ('3\n2\n2\n', True), ('3\n', True), ('3\n1\n1\n', False)]:
            result = self.menu(inputs, tty=tty)
            self.assertNotEqual(result.returncode, 0)
            self.assertNotIn(b'RESULT:', result.stdout)


if __name__ == '__main__':
    unittest.main(verbosity=2)

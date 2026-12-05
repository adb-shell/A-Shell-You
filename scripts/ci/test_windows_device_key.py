"""Exercise the compiled Windows DLL using disposable .invalid identities only.

No HTTP requests, accounts, tokens or production keys are used. Negative tests
modify/delete only keys created for this run's random reserved test origins.
"""
import argparse
import base64
import ctypes as c
from ctypes import wintypes as w
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import uuid


def load_dll(path):
    directory = os.add_dll_directory(str(path.parent))
    library = c.CDLL(str(path))
    library.openworld_device_auth.argtypes = [c.c_char_p, c.c_char_p]
    library.openworld_device_auth.restype = c.c_void_p
    library.openworld_device_auth_free.argtypes = [c.c_void_p]
    library.openworld_device_auth_free.restype = None
    return directory, library


def call(library, origin, message=None):
    result = library.openworld_device_auth(
        origin.encode(), None if message is None else message.encode()
    )
    assert result, "DLL returned a null result"
    try:
        return json.loads(c.string_at(result).decode())
    finally:
        library.openworld_device_auth_free(result)


def decode(value):
    return base64.urlsafe_b64decode(value + "=" * (-len(value) % 4))


def require_identity(value):
    assert "error" not in value, value
    blob = decode(value["public_key"])
    assert len(blob) == 283 and blob[:4] == b"RSA1", "Invalid RSA public blob"
    assert hashlib.sha256(blob).hexdigest() == value["fingerprint"]
    return value


def verify_signature(blob, message, signature):
    bcrypt = c.WinDLL("bcrypt")
    bcrypt.BCryptOpenAlgorithmProvider.argtypes = [c.POINTER(c.c_void_p), w.LPCWSTR, w.LPCWSTR, w.DWORD]
    bcrypt.BCryptImportKeyPair.argtypes = [c.c_void_p, c.c_void_p, w.LPCWSTR, c.POINTER(c.c_void_p), c.c_void_p, w.DWORD, w.DWORD]
    bcrypt.BCryptVerifySignature.argtypes = [c.c_void_p, c.c_void_p, c.c_void_p, w.DWORD, c.c_void_p, w.DWORD, w.DWORD]
    bcrypt.BCryptDestroyKey.argtypes = [c.c_void_p]
    bcrypt.BCryptCloseAlgorithmProvider.argtypes = [c.c_void_p, w.DWORD]

    class Padding(c.Structure):
        _fields_ = [("algorithm", w.LPCWSTR)]

    provider, key = c.c_void_p(), c.c_void_p()
    try:
        assert bcrypt.BCryptOpenAlgorithmProvider(c.byref(provider), "RSA", None, 0) == 0
        assert bcrypt.BCryptImportKeyPair(provider, None, "RSAPUBLICBLOB", c.byref(key), blob, len(blob), 0) == 0
        padding = Padding("SHA256")
        digest = hashlib.sha256(message.encode()).digest()
        assert bcrypt.BCryptVerifySignature(key, c.byref(padding), digest, 32, signature, len(signature), 2) == 0
        wrong = hashlib.sha256((message + "tampered").encode()).digest()
        assert bcrypt.BCryptVerifySignature(key, c.byref(padding), wrong, 32, signature, len(signature), 2) != 0
    finally:
        if key.value:
            bcrypt.BCryptDestroyKey(key)
        if provider.value:
            bcrypt.BCryptCloseAlgorithmProvider(provider, 0)


def inspect_software_key(origin, delete=False):
    # Only this reserved synthetic namespace may ever be deleted by the test.
    assert origin.startswith("https://") and origin.endswith(".openworld-device-test.invalid")
    ncrypt = c.WinDLL("ncrypt")
    ncrypt.NCryptOpenStorageProvider.argtypes = [c.POINTER(c.c_void_p), w.LPCWSTR, w.DWORD]
    ncrypt.NCryptOpenKey.argtypes = [c.c_void_p, c.POINTER(c.c_void_p), w.LPCWSTR, w.DWORD, w.DWORD]
    ncrypt.NCryptGetProperty.argtypes = [c.c_void_p, w.LPCWSTR, c.c_void_p, w.DWORD, c.POINTER(w.DWORD), w.DWORD]
    ncrypt.NCryptExportKey.argtypes = [c.c_void_p, c.c_void_p, w.LPCWSTR, c.c_void_p, c.c_void_p, w.DWORD, c.POINTER(w.DWORD), w.DWORD]
    ncrypt.NCryptDeleteKey.argtypes = [c.c_void_p, w.DWORD]
    ncrypt.NCryptFreeObject.argtypes = [c.c_void_p]
    provider, key = c.c_void_p(), c.c_void_p()
    try:
        assert ncrypt.NCryptOpenStorageProvider(c.byref(provider), "Microsoft Software Key Storage Provider", 0) == 0
        name = "OpenWorld.ApiDevice.v1." + hashlib.sha256(origin.encode()).hexdigest()
        status = ncrypt.NCryptOpenKey(provider, c.byref(key), name, 0, 64)
        if status != 0:
            assert not delete, "Cannot delete nonexistent test key"
            return None
        policy, written = w.DWORD(), w.DWORD()
        assert ncrypt.NCryptGetProperty(key, "Export Policy", c.byref(policy), 4, c.byref(written), 0) == 0
        assert policy.value == 0, "Private export policy must remain disabled"
        private = c.create_string_buffer(4096)
        assert ncrypt.NCryptExportKey(key, None, "RSAPRIVATEBLOB", None, private, len(private), c.byref(written), 0) != 0, "Private key was exportable"
        if delete:
            assert ncrypt.NCryptDeleteKey(key, 64) == 0
            key = c.c_void_p()  # DeleteKey frees the handle on success.
        return {"provider": "software", "export_policy": 0, "private_export_rejected": True}
    finally:
        if key.value:
            ncrypt.NCryptFreeObject(key)
        if provider.value:
            ncrypt.NCryptFreeObject(provider)


def run(dll, output):
    directory, library = load_dll(dll)
    ncrypt = c.WinDLL("ncrypt")
    ncrypt.NCryptOpenStorageProvider.argtypes = [c.POINTER(c.c_void_p), w.LPCWSTR, w.DWORD]
    ncrypt.NCryptFreeObject.argtypes = [c.c_void_p]
    platform = c.c_void_p()
    platform_status = ncrypt.NCryptOpenStorageProvider(c.byref(platform), "Microsoft Platform Crypto Provider", 0)
    if platform.value:
        ncrypt.NCryptFreeObject(platform)
    origin = "https://" + uuid.uuid4().hex + ".openworld-device-test.invalid"
    processes = [subprocess.Popen([sys.executable, __file__, "--worker", str(dll), origin], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True) for _ in range(4)]
    identities = []
    for process in processes:
        stdout, stderr = process.communicate(timeout=60)
        assert process.returncode == 0, stderr
        identities.append(require_identity(json.loads(stdout)))
    assert all(identity == identities[0] for identity in identities), "Concurrent creation changed identity"
    identity = require_identity(call(library, origin))
    assert identity == identities[0], "New process did not reuse identity"
    assert require_identity(call(library, origin + "/api/")) == identity, "Origin scope changed"
    other = origin.replace("https://", "https://other-")
    assert require_identity(call(library, other))["fingerprint"] != identity["fingerprint"], "Different origins share an identity"
    security = inspect_software_key(origin)
    assert security is not None, "Fresh identity did not use software KSP"
    message = "OpenWorld-Device-v1\nsynthetic-challenge\nPOST\n/api/session/heartbeat\n" + "0" * 64 + "\n" + "1" * 64
    proof = call(library, origin, message)
    assert proof["public_key"] == identity["public_key"]
    verify_signature(decode(proof["public_key"]), message, decode(proof["signature"]))
    assert call(library, origin.replace("https://", "http://"))["error"] == "HTTPS_API_REQUIRED"
    assert "error" in call(library, origin, "wrong-prefix")
    origin_hash = hashlib.sha256(origin.encode()).hexdigest()
    pins = list((Path(os.environ["APPDATA"]) / "OpenWorld").glob("**/device-keys/" + origin_hash + ".json"))
    assert len(pins) == 1, "Expected one persisted provider pin"
    pin_path = pins[0]
    original = pin_path.read_bytes()
    pin = json.loads(original)
    assert pin["provider"] == "Microsoft Software Key Storage Provider"
    assert pin["fingerprint"] == identity["fingerprint"]
    try:
        pin_path.write_text("invalid json", encoding="utf-8")
        assert call(library, origin)["error"] == "DEVICE_KEY_PIN_INVALID"
        changed = dict(pin, fingerprint="0" * 64)
        pin_path.write_text(json.dumps(changed), encoding="utf-8")
        assert call(library, origin)["error"] == "DEVICE_KEY_CHANGED"
        # A pinned TPM identity must not fall back to the existing software key.
        changed = dict(pin, provider="Microsoft Platform Crypto Provider")
        pin_path.write_text(json.dumps(changed), encoding="utf-8")
        assert "error" in call(library, origin), "Pinned provider silently changed"
    finally:
        pin_path.write_bytes(original)
    assert require_identity(call(library, origin)) == identity
    # Simulate a crash after key creation but before pin write, using only our key.
    pin_path.unlink()
    assert require_identity(call(library, origin)) == identity
    assert json.loads(pin_path.read_bytes()) == pin
    inspect_software_key(origin, delete=True)
    assert call(library, origin)["error"] == "DEVICE_KEY_MISSING", "Missing pinned key was recreated"
    assert inspect_software_key(origin) is None, "Negative test recreated the deleted identity"
    evidence = {
        "status": "PASS", "commit": os.getenv("GITHUB_SHA"),
        "dll_sha256_before_signing": hashlib.sha256(dll.read_bytes()).hexdigest(),
        "checks": ["concurrent_creation_4_processes", "restart_persistence", "origin_scope", "software_ksp", "private_export_rejected", "rsa_sha256_signature", "tampered_message_rejected", "http_rejected", "invalid_proof_rejected", "corrupt_pin_rejected", "changed_fingerprint_rejected", "pinned_provider_no_fallback", "uncommitted_pin_recovery", "missing_pinned_key_not_recreated"],
        "key_security": security,
        "platform_provider_status": f"0x{platform_status & 0xffffffff:08x}",
        "physical_tpm_migration": "NOT_RUN; separate hardware acceptance required",
        "production_account_api": "NOT_RUN; no network requests",
    }
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(evidence, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(evidence, indent=2))
    directory.close()


if __name__ == "__main__":
    if len(sys.argv) == 4 and sys.argv[1] == "--worker":
        directory, library = load_dll(Path(sys.argv[2]).resolve())
        print(json.dumps(call(library, sys.argv[3])))
    else:
        parser = argparse.ArgumentParser()
        parser.add_argument("--dll", type=Path, required=True)
        parser.add_argument("--output", type=Path, required=True)
        args = parser.parse_args()
        run(args.dll.resolve(), args.output.resolve())

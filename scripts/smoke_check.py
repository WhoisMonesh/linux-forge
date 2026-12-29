#!/usr/bin/env python3
"""Lightweight E2E HTTP smoke test against the compiled bin/lf-server binary."""
import json
import os
import subprocess
import tempfile
import time
import urllib.request

PORT = 18094
BASE = f"http://127.0.0.1:{PORT}"


def req(path, method="GET", data=None):
    body = json.dumps(data).encode() if data is not None else None
    headers = {"Content-Type": "application/json"} if body is not None else {}
    r = urllib.request.Request(BASE + path, data=body, headers=headers, method=method)
    with urllib.request.urlopen(r, timeout=10) as resp:
        return resp.status, resp.read().decode()


def main() -> int:
    with tempfile.TemporaryDirectory() as tmp:
        env = os.environ.copy()
        proc = subprocess.Popen(
            ["./bin/lf-server", "--addr", f"127.0.0.1:{PORT}", "--banks", "banks", "--state", tmp],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            env=env,
        )
        try:
            for _ in range(40):
                try:
                    code, body = req("/healthz")
                    if code == 200 and body.strip() == "ok":
                        break
                except Exception:
                    time.sleep(0.15)
            else:
                raise RuntimeError("lf-server did not become healthy in time")

            for ep in ("/api/info", "/api/banks", "/api/roadmaps", "/api/srs/due", "/api/topology"):
                code, raw = req(ep)
                assert code == 200, f"{ep} returned {code}"
                json.loads(raw)

            code, _ = req(
                "/api/session/start",
                method="POST",
                data={"bankId": "ansible-automation", "mode": "training", "seed": "abc123"},
            )
            assert code == 200, f"session start returned {code}"

            code, raw = req("/api/system/files")
            assert code == 200
            files = json.loads(raw)["files"]
            assert files, "expected at least one staged lab file"
            fpath = files[0]["path"]

            code, raw = req(f"/api/system/file?path={urllib.request.quote(fpath)}")
            assert code == 200
            orig = json.loads(raw)["content"]

            code, _ = req("/api/system/file", method="PUT", data={"path": fpath, "content": orig + "\n# smoke-edit\n"})
            assert code == 200

            code, raw = req(f"/api/system/file/diff?path={urllib.request.quote(fpath)}")
            assert code == 200, f"diff returned {code}"
            diff_obj = json.loads(raw)
            assert diff_obj["changed"] is True and "+# smoke-edit" in diff_obj["diff"]

            code, raw = req("/api/chaos/inject", method="POST", data={"scenario": "nginx-down"})
            assert code == 200
            code, raw = req("/api/chaos/heal", method="POST", data={})
            assert code == 200

            print("SMOKE OK: healthz, info, banks, roadmaps, srs, topology, diff, chaos inject/heal verified!")
            return 0
        finally:
            proc.terminate()
            try:
                proc.wait(timeout=5)
            except subprocess.TimeoutExpired:
                proc.kill()


if __name__ == "__main__":
    raise SystemExit(main())

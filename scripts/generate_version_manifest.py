#!/usr/bin/env python3
"""Generate version.json manifest with recent git commit changelog for pure-browser WASM OTA."""
import json
import os
import subprocess
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "web" / "public" / "version.json"


def git(*args: str) -> str:
    try:
        return subprocess.check_output(["git", *args], cwd=ROOT, text=True).strip()
    except Exception:
        return ""


def main() -> int:
    ver = (ROOT / "VERSION").read_text().strip() if (ROOT / "VERSION").exists() else "0.5.0"
    commit = os.environ.get("LF_COMMIT") or git("rev-parse", "--short", "HEAD") or "dev"
    channel = os.environ.get("LF_CHANNEL") or "dev"
    raw_log = git("log", "-n", "10", "--pretty=format:%h%x09%s%x09%cI%x09%an")
    changelog = []
    for ln in raw_log.splitlines():
        parts = ln.split("\t")
        if len(parts) >= 3:
            changelog.append({
                "sha": parts[0],
                "message": parts[1],
                "date": parts[2],
                "author": parts[3] if len(parts) > 3 else "",
            })
    manifest = {
        "version": ver,
        "commit": commit,
        "channel": channel,
        "builtAt": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "changelog": changelog,
        "releaseUrl": f"https://github.com/WhoisMonesh/linux-forge/commits/{channel}",
    }
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(manifest, indent=2) + "\n")
    print(f"Wrote {OUT} (v{ver} @ {commit}, {len(changelog)} changelog entries)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

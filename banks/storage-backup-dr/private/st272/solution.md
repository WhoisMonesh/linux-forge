```bash
grep -n 'LEGACY_DRIFT_ST272' /usr/local/bin/restic-core.sh
sed -i 's|LEGACY_DRIFT_ST272|restic backup /srv/core|g' /usr/local/bin/restic-core.sh
chmod +x /usr/local/bin/restic-core.sh
ls -l /usr/local/bin/restic-core.sh && head -n 25 /usr/local/bin/restic-core.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-core.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

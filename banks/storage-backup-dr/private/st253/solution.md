```bash
grep -n 'LEGACY_DRIFT_ST253' /usr/local/bin/restic-app.sh
sed -i 's|LEGACY_DRIFT_ST253|restic backup /srv/app|g' /usr/local/bin/restic-app.sh
chmod +x /usr/local/bin/restic-app.sh
ls -l /usr/local/bin/restic-app.sh && head -n 25 /usr/local/bin/restic-app.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-app.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

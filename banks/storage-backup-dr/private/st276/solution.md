```bash
grep -n 'LEGACY_DRIFT_ST276' /usr/local/bin/restic-db.sh
sed -i 's|LEGACY_DRIFT_ST276|restic backup /srv/db|g' /usr/local/bin/restic-db.sh
chmod +x /usr/local/bin/restic-db.sh
ls -l /usr/local/bin/restic-db.sh && head -n 25 /usr/local/bin/restic-db.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-db.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

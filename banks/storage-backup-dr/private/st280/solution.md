```bash
grep -n 'LEGACY_DRIFT_ST280' /usr/local/bin/restic-etl.sh
sed -i 's|LEGACY_DRIFT_ST280|restic backup /srv/etl|g' /usr/local/bin/restic-etl.sh
chmod +x /usr/local/bin/restic-etl.sh
ls -l /usr/local/bin/restic-etl.sh && head -n 25 /usr/local/bin/restic-etl.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-etl.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

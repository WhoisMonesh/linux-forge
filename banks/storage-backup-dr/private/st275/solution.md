```bash
grep -n 'LEGACY_DRIFT_ST275' /usr/local/bin/restic-data.sh
sed -i 's|LEGACY_DRIFT_ST275|restic backup /srv/data|g' /usr/local/bin/restic-data.sh
chmod +x /usr/local/bin/restic-data.sh
ls -l /usr/local/bin/restic-data.sh && head -n 25 /usr/local/bin/restic-data.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-data.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

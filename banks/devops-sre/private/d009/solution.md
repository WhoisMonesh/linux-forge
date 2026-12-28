```bash
grep -n 'LEGACY_DRIFT_D009' /usr/local/bin/backup-etc.sh
sed -i 's|LEGACY_DRIFT_D009|tar -czf|g' /usr/local/bin/backup-etc.sh
chmod +x /usr/local/bin/backup-etc.sh
ls -l /usr/local/bin/backup-etc.sh && head -n 25 /usr/local/bin/backup-etc.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/backup-etc.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

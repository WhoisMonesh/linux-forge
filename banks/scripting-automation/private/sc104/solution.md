```bash
grep -n 'LEGACY_DRIFT_SC104' /opt/scripts/backup/lens.sh
sed -i 's|LEGACY_DRIFT_SC104|tar -czf /var/backups/lens.tar.gz /etc|g' /opt/scripts/backup/lens.sh
chmod +x /opt/scripts/backup/lens.sh
ls -l /opt/scripts/backup/lens.sh && head -n 25 /opt/scripts/backup/lens.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/lens.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

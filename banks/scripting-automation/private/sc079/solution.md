```bash
grep -n 'LEGACY_DRIFT_SC079' /opt/scripts/backup/core.sh
sed -i 's|LEGACY_DRIFT_SC079|tar -czf /var/backups/core.tar.gz /etc|g' /opt/scripts/backup/core.sh
chmod +x /opt/scripts/backup/core.sh
ls -l /opt/scripts/backup/core.sh && head -n 25 /opt/scripts/backup/core.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/core.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

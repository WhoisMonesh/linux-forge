```bash
grep -n 'LEGACY_DRIFT_SC097' /opt/scripts/backup/jade.sh
sed -i 's|LEGACY_DRIFT_SC097|tar -czf /var/backups/jade.tar.gz /etc|g' /opt/scripts/backup/jade.sh
chmod +x /opt/scripts/backup/jade.sh
ls -l /opt/scripts/backup/jade.sh && head -n 25 /opt/scripts/backup/jade.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/jade.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

```bash
grep -n 'LEGACY_DRIFT_SC099' /opt/scripts/backup/kernel.sh
sed -i 's|LEGACY_DRIFT_SC099|tar -czf /var/backups/kernel.tar.gz /etc|g' /opt/scripts/backup/kernel.sh
chmod +x /opt/scripts/backup/kernel.sh
ls -l /opt/scripts/backup/kernel.sh && head -n 25 /opt/scripts/backup/kernel.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/kernel.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

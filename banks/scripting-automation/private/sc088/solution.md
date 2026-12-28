```bash
grep -n 'LEGACY_DRIFT_SC088' /opt/scripts/backup/forge.sh
sed -i 's|LEGACY_DRIFT_SC088|tar -czf /var/backups/forge.tar.gz /etc|g' /opt/scripts/backup/forge.sh
chmod +x /opt/scripts/backup/forge.sh
ls -l /opt/scripts/backup/forge.sh && head -n 25 /opt/scripts/backup/forge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/forge.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

```bash
grep -n 'LEGACY_DRIFT_SC083' /opt/scripts/backup/edge.sh
sed -i 's|LEGACY_DRIFT_SC083|tar -czf /var/backups/edge.tar.gz /etc|g' /opt/scripts/backup/edge.sh
chmod +x /opt/scripts/backup/edge.sh
ls -l /opt/scripts/backup/edge.sh && head -n 25 /opt/scripts/backup/edge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/edge.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

```bash
grep -n 'LEGACY_DRIFT_SC072' /opt/scripts/backup/bridge.sh
sed -i 's|LEGACY_DRIFT_SC072|tar -czf /var/backups/bridge.tar.gz /etc|g' /opt/scripts/backup/bridge.sh
chmod +x /opt/scripts/backup/bridge.sh
ls -l /opt/scripts/backup/bridge.sh && head -n 25 /opt/scripts/backup/bridge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/bridge.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

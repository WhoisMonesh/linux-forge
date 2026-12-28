```bash
grep -n 'LEGACY_DRIFT_SC114' /opt/scripts/backup/nova.sh
sed -i 's|LEGACY_DRIFT_SC114|tar -czf /var/backups/nova.tar.gz /etc|g' /opt/scripts/backup/nova.sh
chmod +x /opt/scripts/backup/nova.sh
ls -l /opt/scripts/backup/nova.sh && head -n 25 /opt/scripts/backup/nova.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/nova.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

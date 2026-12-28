```bash
grep -n 'LEGACY_DRIFT_SC070' /opt/scripts/backup/atlas.sh
sed -i 's|LEGACY_DRIFT_SC070|tar -czf /var/backups/atlas.tar.gz /etc|g' /opt/scripts/backup/atlas.sh
chmod +x /opt/scripts/backup/atlas.sh
ls -l /opt/scripts/backup/atlas.sh && head -n 25 /opt/scripts/backup/atlas.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/atlas.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

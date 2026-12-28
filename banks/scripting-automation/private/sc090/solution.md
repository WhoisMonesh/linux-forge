```bash
grep -n 'LEGACY_DRIFT_SC090' /opt/scripts/backup/fusion.sh
sed -i 's|LEGACY_DRIFT_SC090|tar -czf /var/backups/fusion.tar.gz /etc|g' /opt/scripts/backup/fusion.sh
chmod +x /opt/scripts/backup/fusion.sh
ls -l /opt/scripts/backup/fusion.sh && head -n 25 /opt/scripts/backup/fusion.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/fusion.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

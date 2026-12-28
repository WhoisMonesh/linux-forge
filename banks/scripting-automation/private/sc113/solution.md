```bash
grep -n 'LEGACY_DRIFT_SC113' /opt/scripts/backup/node.sh
sed -i 's|LEGACY_DRIFT_SC113|tar -czf /var/backups/node.tar.gz /etc|g' /opt/scripts/backup/node.sh
chmod +x /opt/scripts/backup/node.sh
ls -l /opt/scripts/backup/node.sh && head -n 25 /opt/scripts/backup/node.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/node.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

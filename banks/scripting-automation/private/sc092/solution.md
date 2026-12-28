```bash
grep -n 'LEGACY_DRIFT_SC092' /opt/scripts/backup/granite.sh
sed -i 's|LEGACY_DRIFT_SC092|tar -czf /var/backups/granite.tar.gz /etc|g' /opt/scripts/backup/granite.sh
chmod +x /opt/scripts/backup/granite.sh
ls -l /opt/scripts/backup/granite.sh && head -n 25 /opt/scripts/backup/granite.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/granite.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

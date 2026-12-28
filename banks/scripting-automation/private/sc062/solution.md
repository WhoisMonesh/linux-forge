```bash
grep -n 'LEGACY_DRIFT_SC062' /opt/scripts/backup/beta.sh
sed -i 's|LEGACY_DRIFT_SC062|tar -czf /var/backups/beta.tar.gz /etc|g' /opt/scripts/backup/beta.sh
chmod +x /opt/scripts/backup/beta.sh
ls -l /opt/scripts/backup/beta.sh && head -n 25 /opt/scripts/backup/beta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/beta.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

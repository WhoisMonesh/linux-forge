```bash
grep -n 'strict_mode_disabled' /opt/scripts/backup/cedar.sh
sed -i 's|strict_mode_disabled|tar -czf /var/backups/cedar.tar.gz /etc|g' /opt/scripts/backup/cedar.sh
chmod +x /opt/scripts/backup/cedar.sh
ls -l /opt/scripts/backup/cedar.sh && head -n 25 /opt/scripts/backup/cedar.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/cedar.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

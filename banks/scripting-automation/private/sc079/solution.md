```bash
grep -n 'strict_mode_disabled' /opt/scripts/backup/core.sh
sed -i 's|strict_mode_disabled|tar -czf /var/backups/core.tar.gz /etc|g' /opt/scripts/backup/core.sh
chmod +x /opt/scripts/backup/core.sh
ls -l /opt/scripts/backup/core.sh && head -n 25 /opt/scripts/backup/core.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/core.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

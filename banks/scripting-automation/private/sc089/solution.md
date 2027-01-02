```bash
grep -n 'strict_mode_disabled' /opt/scripts/backup/frost.sh
sed -i 's|strict_mode_disabled|tar -czf /var/backups/frost.tar.gz /etc|g' /opt/scripts/backup/frost.sh
chmod +x /opt/scripts/backup/frost.sh
ls -l /opt/scripts/backup/frost.sh && head -n 25 /opt/scripts/backup/frost.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/frost.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

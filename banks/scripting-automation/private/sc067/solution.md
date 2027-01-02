```bash
grep -n 'strict_mode_disabled' /opt/scripts/backup/theta.sh
sed -i 's|strict_mode_disabled|tar -czf /var/backups/theta.tar.gz /etc|g' /opt/scripts/backup/theta.sh
chmod +x /opt/scripts/backup/theta.sh
ls -l /opt/scripts/backup/theta.sh && head -n 25 /opt/scripts/backup/theta.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/theta.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

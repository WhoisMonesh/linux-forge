```bash
grep -n 'strict_mode_disabled' /opt/scripts/backup/falcon.sh
sed -i 's|strict_mode_disabled|tar -czf /var/backups/falcon.tar.gz /etc|g' /opt/scripts/backup/falcon.sh
chmod +x /opt/scripts/backup/falcon.sh
ls -l /opt/scripts/backup/falcon.sh && head -n 25 /opt/scripts/backup/falcon.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/falcon.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

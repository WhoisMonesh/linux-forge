```bash
grep -n 'strict_mode_disabled' /opt/scripts/backup/lantern.sh
sed -i 's|strict_mode_disabled|tar -czf /var/backups/lantern.tar.gz /etc|g' /opt/scripts/backup/lantern.sh
chmod +x /opt/scripts/backup/lantern.sh
ls -l /opt/scripts/backup/lantern.sh && head -n 25 /opt/scripts/backup/lantern.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/lantern.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

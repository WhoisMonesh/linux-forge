```bash
grep -n 'strict_mode_disabled' /opt/scripts/backup/forge.sh
sed -i 's|strict_mode_disabled|tar -czf /var/backups/forge.tar.gz /etc|g' /opt/scripts/backup/forge.sh
chmod +x /opt/scripts/backup/forge.sh
ls -l /opt/scripts/backup/forge.sh && head -n 25 /opt/scripts/backup/forge.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/forge.sh` contained a drifted/misconfigured value (`strict_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

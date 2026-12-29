```bash
grep -n 'deprecated_script_val' /opt/scripts/backup/harbor.sh
sed -i 's|deprecated_script_val|tar -czf /var/backups/harbor.tar.gz /etc|g' /opt/scripts/backup/harbor.sh
chmod +x /opt/scripts/backup/harbor.sh
ls -l /opt/scripts/backup/harbor.sh && head -n 25 /opt/scripts/backup/harbor.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/harbor.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

```bash
grep -n 'deprecated_script_val' /opt/scripts/backup/origin.sh
sed -i 's|deprecated_script_val|tar -czf /var/backups/origin.tar.gz /etc|g' /opt/scripts/backup/origin.sh
chmod +x /opt/scripts/backup/origin.sh
ls -l /opt/scripts/backup/origin.sh && head -n 25 /opt/scripts/backup/origin.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/origin.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

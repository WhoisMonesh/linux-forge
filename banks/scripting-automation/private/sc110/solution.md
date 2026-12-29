```bash
grep -n 'deprecated_script_val' /opt/scripts/backup/meteor.sh
sed -i 's|deprecated_script_val|tar -czf /var/backups/meteor.tar.gz /etc|g' /opt/scripts/backup/meteor.sh
chmod +x /opt/scripts/backup/meteor.sh
ls -l /opt/scripts/backup/meteor.sh && head -n 25 /opt/scripts/backup/meteor.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/meteor.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

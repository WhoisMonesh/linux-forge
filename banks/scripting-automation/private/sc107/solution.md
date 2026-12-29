```bash
grep -n 'deprecated_script_val' /opt/scripts/backup/meadow.sh
sed -i 's|deprecated_script_val|tar -czf /var/backups/meadow.tar.gz /etc|g' /opt/scripts/backup/meadow.sh
chmod +x /opt/scripts/backup/meadow.sh
ls -l /opt/scripts/backup/meadow.sh && head -n 25 /opt/scripts/backup/meadow.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/meadow.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

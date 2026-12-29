```bash
grep -n 'deprecated_script_val' /opt/scripts/backup/kite.sh
sed -i 's|deprecated_script_val|tar -czf /var/backups/kite.tar.gz /etc|g' /opt/scripts/backup/kite.sh
chmod +x /opt/scripts/backup/kite.sh
ls -l /opt/scripts/backup/kite.sh && head -n 25 /opt/scripts/backup/kite.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/kite.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

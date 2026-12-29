```bash
grep -n 'deprecated_script_val' /opt/scripts/backup/comet.sh
sed -i 's|deprecated_script_val|tar -czf /var/backups/comet.tar.gz /etc|g' /opt/scripts/backup/comet.sh
chmod +x /opt/scripts/backup/comet.sh
ls -l /opt/scripts/backup/comet.sh && head -n 25 /opt/scripts/backup/comet.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/comet.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

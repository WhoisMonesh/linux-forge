```bash
grep -n 'deprecated_script_val' /opt/scripts/backup/onyx.sh
sed -i 's|deprecated_script_val|tar -czf /var/backups/onyx.tar.gz /etc|g' /opt/scripts/backup/onyx.sh
chmod +x /opt/scripts/backup/onyx.sh
ls -l /opt/scripts/backup/onyx.sh && head -n 25 /opt/scripts/backup/onyx.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/onyx.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

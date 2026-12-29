```bash
grep -n 'deprecated_script_val' /opt/scripts/backup/fusion.sh
sed -i 's|deprecated_script_val|tar -czf /var/backups/fusion.tar.gz /etc|g' /opt/scripts/backup/fusion.sh
chmod +x /opt/scripts/backup/fusion.sh
ls -l /opt/scripts/backup/fusion.sh && head -n 25 /opt/scripts/backup/fusion.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/backup/fusion.sh` contained a drifted/misconfigured value (`deprecated_script_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

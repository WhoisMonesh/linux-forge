```bash
grep -n 'deprecated_sre_opt' /usr/local/bin/backup-etc.sh
sed -i 's|deprecated_sre_opt|tar -czf|g' /usr/local/bin/backup-etc.sh
chmod +x /usr/local/bin/backup-etc.sh
ls -l /usr/local/bin/backup-etc.sh && head -n 25 /usr/local/bin/backup-etc.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/backup-etc.sh` contained a drifted/misconfigured value (`deprecated_sre_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

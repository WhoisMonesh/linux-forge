```bash
grep -n 'old_backup_dataset' /usr/local/bin/restic-acct.sh
sed -i 's|old_backup_dataset|restic backup /srv/acct|g' /usr/local/bin/restic-acct.sh
chmod +x /usr/local/bin/restic-acct.sh
ls -l /usr/local/bin/restic-acct.sh && head -n 25 /usr/local/bin/restic-acct.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-acct.sh` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

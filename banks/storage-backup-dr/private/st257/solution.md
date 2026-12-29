```bash
grep -n 'old_backup_dataset' /usr/local/bin/restic-bak.sh
sed -i 's|old_backup_dataset|restic backup /srv/bak|g' /usr/local/bin/restic-bak.sh
chmod +x /usr/local/bin/restic-bak.sh
ls -l /usr/local/bin/restic-bak.sh && head -n 25 /usr/local/bin/restic-bak.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-bak.sh` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

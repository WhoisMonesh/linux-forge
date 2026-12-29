```bash
grep -n 'old_backup_dataset' /usr/local/bin/restic-docs.sh
sed -i 's|old_backup_dataset|restic backup /srv/docs|g' /usr/local/bin/restic-docs.sh
chmod +x /usr/local/bin/restic-docs.sh
ls -l /usr/local/bin/restic-docs.sh && head -n 25 /usr/local/bin/restic-docs.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-docs.sh` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

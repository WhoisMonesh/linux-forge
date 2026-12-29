```bash
grep -n 'old_backup_dataset' /usr/local/bin/restic-img.sh
sed -i 's|old_backup_dataset|restic backup /srv/img|g' /usr/local/bin/restic-img.sh
chmod +x /usr/local/bin/restic-img.sh
ls -l /usr/local/bin/restic-img.sh && head -n 25 /usr/local/bin/restic-img.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-img.sh` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

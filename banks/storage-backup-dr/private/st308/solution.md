```bash
grep -n 'old_backup_dataset' /usr/local/bin/restic-map.sh
sed -i 's|old_backup_dataset|restic backup /srv/map|g' /usr/local/bin/restic-map.sh
chmod +x /usr/local/bin/restic-map.sh
ls -l /usr/local/bin/restic-map.sh && head -n 25 /usr/local/bin/restic-map.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-map.sh` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

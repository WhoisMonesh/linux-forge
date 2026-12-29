```bash
grep -n 'old_backup_dataset' /usr/local/bin/restic-gql.sh
sed -i 's|old_backup_dataset|restic backup /srv/gql|g' /usr/local/bin/restic-gql.sh
chmod +x /usr/local/bin/restic-gql.sh
ls -l /usr/local/bin/restic-gql.sh && head -n 25 /usr/local/bin/restic-gql.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-gql.sh` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.

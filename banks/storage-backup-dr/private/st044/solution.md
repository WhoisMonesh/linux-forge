```bash
grep -n 'old_backup_dataset' /etc/zfs/conf.d/gql.conf
sed -i 's|old_backup_dataset|tank/gql|g' /etc/zfs/conf.d/gql.conf
cat /etc/zfs/conf.d/gql.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/gql.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

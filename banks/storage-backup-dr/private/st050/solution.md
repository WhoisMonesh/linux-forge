```bash
grep -n 'old_backup_dataset' /etc/zfs/conf.d/iam.conf
sed -i 's|old_backup_dataset|tank/iam|g' /etc/zfs/conf.d/iam.conf
cat /etc/zfs/conf.d/iam.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/iam.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'old_backup_dataset' /etc/zfs/conf.d/flow.conf
sed -i 's|old_backup_dataset|tank/flow|g' /etc/zfs/conf.d/flow.conf
cat /etc/zfs/conf.d/flow.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/flow.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

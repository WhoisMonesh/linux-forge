```bash
grep -n 'old_backup_dataset' /etc/zfs/conf.d/mesh.conf
sed -i 's|old_backup_dataset|tank/mesh|g' /etc/zfs/conf.d/mesh.conf
cat /etc/zfs/conf.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/mesh.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

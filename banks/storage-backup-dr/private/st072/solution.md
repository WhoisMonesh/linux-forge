```bash
grep -n 'old_backup_dataset' /etc/mdadm/conf.d/batch.conf
sed -i 's|old_backup_dataset|/dev/md/batch|g' /etc/mdadm/conf.d/batch.conf
cat /etc/mdadm/conf.d/batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/batch.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

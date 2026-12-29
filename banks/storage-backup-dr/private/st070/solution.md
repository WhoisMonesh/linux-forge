```bash
grep -n 'old_backup_dataset' /etc/mdadm/conf.d/auto.conf
sed -i 's|old_backup_dataset|/dev/md/auto|g' /etc/mdadm/conf.d/auto.conf
cat /etc/mdadm/conf.d/auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/auto.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'old_backup_dataset' /etc/mdadm/conf.d/arch.conf
sed -i 's|old_backup_dataset|/dev/md/arch|g' /etc/mdadm/conf.d/arch.conf
cat /etc/mdadm/conf.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/arch.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

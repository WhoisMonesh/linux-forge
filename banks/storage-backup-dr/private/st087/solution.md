```bash
grep -n 'old_backup_dataset' /etc/mdadm/conf.d/crm.conf
sed -i 's|old_backup_dataset|/dev/md/crm|g' /etc/mdadm/conf.d/crm.conf
cat /etc/mdadm/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/crm.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

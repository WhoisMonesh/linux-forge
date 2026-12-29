```bash
grep -n 'old_backup_dataset' /etc/samba/conf.d/inv.conf
sed -i 's|old_backup_dataset|path = /srv/smb/inv|g' /etc/samba/conf.d/inv.conf
cat /etc/samba/conf.d/inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/inv.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

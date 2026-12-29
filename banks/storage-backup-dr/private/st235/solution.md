```bash
grep -n 'old_backup_dataset' /etc/samba/conf.d/hr.conf
sed -i 's|old_backup_dataset|path = /srv/smb/hr|g' /etc/samba/conf.d/hr.conf
cat /etc/samba/conf.d/hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/hr.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

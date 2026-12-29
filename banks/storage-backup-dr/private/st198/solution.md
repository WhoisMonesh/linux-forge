```bash
grep -n 'old_backup_dataset' /etc/samba/conf.d/blob.conf
sed -i 's|old_backup_dataset|path = /srv/smb/blob|g' /etc/samba/conf.d/blob.conf
cat /etc/samba/conf.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/blob.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

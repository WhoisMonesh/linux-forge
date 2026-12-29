```bash
grep -n 'old_backup_dataset' /etc/samba/conf.d/key.conf
sed -i 's|old_backup_dataset|path = /srv/smb/key|g' /etc/samba/conf.d/key.conf
cat /etc/samba/conf.d/key.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/key.conf` contained a drifted/misconfigured value (`old_backup_dataset`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

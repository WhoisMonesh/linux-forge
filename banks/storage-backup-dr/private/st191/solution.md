```bash
grep -n 'LEGACY_DRIFT_ST191' /etc/samba/conf.d/app.conf
sed -i 's|LEGACY_DRIFT_ST191|path = /srv/smb/app|g' /etc/samba/conf.d/app.conf
cat /etc/samba/conf.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/app.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

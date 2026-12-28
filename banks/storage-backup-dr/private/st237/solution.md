```bash
grep -n 'LEGACY_DRIFT_ST237' /etc/samba/conf.d/idx.conf
sed -i 's|LEGACY_DRIFT_ST237|path = /srv/smb/idx|g' /etc/samba/conf.d/idx.conf
cat /etc/samba/conf.d/idx.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/idx.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

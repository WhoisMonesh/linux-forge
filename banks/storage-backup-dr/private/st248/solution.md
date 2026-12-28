```bash
grep -n 'LEGACY_DRIFT_ST248' /etc/samba/conf.d/meta.conf
sed -i 's|LEGACY_DRIFT_ST248|path = /srv/smb/meta|g' /etc/samba/conf.d/meta.conf
cat /etc/samba/conf.d/meta.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/meta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

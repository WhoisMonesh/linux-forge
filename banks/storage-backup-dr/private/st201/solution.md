```bash
grep -n 'LEGACY_DRIFT_ST201' /etc/samba/conf.d/cache.conf
sed -i 's|LEGACY_DRIFT_ST201|path = /srv/smb/cache|g' /etc/samba/conf.d/cache.conf
cat /etc/samba/conf.d/cache.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/cache.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

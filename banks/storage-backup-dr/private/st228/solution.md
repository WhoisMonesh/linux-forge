```bash
grep -n 'LEGACY_DRIFT_ST228' /etc/samba/conf.d/geo.conf
sed -i 's|LEGACY_DRIFT_ST228|path = /srv/smb/geo|g' /etc/samba/conf.d/geo.conf
cat /etc/samba/conf.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

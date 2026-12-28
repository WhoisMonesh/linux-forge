```bash
grep -n 'LEGACY_DRIFT_ST246' /etc/samba/conf.d/map.conf
sed -i 's|LEGACY_DRIFT_ST246|path = /srv/smb/map|g' /etc/samba/conf.d/map.conf
cat /etc/samba/conf.d/map.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/map.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

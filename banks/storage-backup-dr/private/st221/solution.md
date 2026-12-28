```bash
grep -n 'LEGACY_DRIFT_ST221' /etc/samba/conf.d/fed.conf
sed -i 's|LEGACY_DRIFT_ST221|path = /srv/smb/fed|g' /etc/samba/conf.d/fed.conf
cat /etc/samba/conf.d/fed.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/fed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

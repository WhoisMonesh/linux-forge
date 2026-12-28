```bash
grep -n 'LEGACY_DRIFT_ST239' /etc/samba/conf.d/ing.conf
sed -i 's|LEGACY_DRIFT_ST239|path = /srv/smb/ing|g' /etc/samba/conf.d/ing.conf
cat /etc/samba/conf.d/ing.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/ing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

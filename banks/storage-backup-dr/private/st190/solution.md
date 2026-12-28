```bash
grep -n 'LEGACY_DRIFT_ST190' /etc/samba/conf.d/api.conf
sed -i 's|LEGACY_DRIFT_ST190|path = /srv/smb/api|g' /etc/samba/conf.d/api.conf
cat /etc/samba/conf.d/api.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/api.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

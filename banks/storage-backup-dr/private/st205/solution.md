```bash
grep -n 'LEGACY_DRIFT_ST205' /etc/samba/conf.d/cert.conf
sed -i 's|LEGACY_DRIFT_ST205|path = /srv/smb/cert|g' /etc/samba/conf.d/cert.conf
cat /etc/samba/conf.d/cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/cert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

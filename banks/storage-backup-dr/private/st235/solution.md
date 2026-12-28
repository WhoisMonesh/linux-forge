```bash
grep -n 'LEGACY_DRIFT_ST235' /etc/samba/conf.d/hr.conf
sed -i 's|LEGACY_DRIFT_ST235|path = /srv/smb/hr|g' /etc/samba/conf.d/hr.conf
cat /etc/samba/conf.d/hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/hr.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

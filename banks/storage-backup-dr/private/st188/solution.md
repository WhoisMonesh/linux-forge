```bash
grep -n 'LEGACY_DRIFT_ST188' /etc/samba/conf.d/adm.conf
sed -i 's|LEGACY_DRIFT_ST188|path = /srv/smb/adm|g' /etc/samba/conf.d/adm.conf
cat /etc/samba/conf.d/adm.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/adm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

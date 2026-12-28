```bash
grep -n 'LEGACY_DRIFT_ST211' /etc/samba/conf.d/crm.conf
sed -i 's|LEGACY_DRIFT_ST211|path = /srv/smb/crm|g' /etc/samba/conf.d/crm.conf
cat /etc/samba/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

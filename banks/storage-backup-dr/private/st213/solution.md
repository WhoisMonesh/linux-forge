```bash
grep -n 'LEGACY_DRIFT_ST213' /etc/samba/conf.d/data.conf
sed -i 's|LEGACY_DRIFT_ST213|path = /srv/smb/data|g' /etc/samba/conf.d/data.conf
cat /etc/samba/conf.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

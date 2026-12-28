```bash
grep -n 'LEGACY_DRIFT_ST209' /etc/samba/conf.d/cms.conf
sed -i 's|LEGACY_DRIFT_ST209|path = /srv/smb/cms|g' /etc/samba/conf.d/cms.conf
cat /etc/samba/conf.d/cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/cms.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

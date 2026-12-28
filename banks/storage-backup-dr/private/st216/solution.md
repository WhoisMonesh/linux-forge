```bash
grep -n 'LEGACY_DRIFT_ST216' /etc/samba/conf.d/docs.conf
sed -i 's|LEGACY_DRIFT_ST216|path = /srv/smb/docs|g' /etc/samba/conf.d/docs.conf
cat /etc/samba/conf.d/docs.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/docs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

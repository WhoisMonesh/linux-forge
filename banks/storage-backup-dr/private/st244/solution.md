```bash
grep -n 'LEGACY_DRIFT_ST244' /etc/samba/conf.d/log.conf
sed -i 's|LEGACY_DRIFT_ST244|path = /srv/smb/log|g' /etc/samba/conf.d/log.conf
cat /etc/samba/conf.d/log.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/log.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

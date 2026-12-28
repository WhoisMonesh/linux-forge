```bash
grep -n 'LEGACY_DRIFT_ST204' /etc/samba/conf.d/cdn.conf
sed -i 's|LEGACY_DRIFT_ST204|path = /srv/smb/cdn|g' /etc/samba/conf.d/cdn.conf
cat /etc/samba/conf.d/cdn.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/cdn.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

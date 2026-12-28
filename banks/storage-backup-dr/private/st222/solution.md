```bash
grep -n 'LEGACY_DRIFT_ST222' /etc/samba/conf.d/file.conf
sed -i 's|LEGACY_DRIFT_ST222|path = /srv/smb/file|g' /etc/samba/conf.d/file.conf
cat /etc/samba/conf.d/file.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/file.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

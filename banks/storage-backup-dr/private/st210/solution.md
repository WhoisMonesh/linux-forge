```bash
grep -n 'LEGACY_DRIFT_ST210' /etc/samba/conf.d/core.conf
sed -i 's|LEGACY_DRIFT_ST210|path = /srv/smb/core|g' /etc/samba/conf.d/core.conf
cat /etc/samba/conf.d/core.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/core.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

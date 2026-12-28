```bash
grep -n 'LEGACY_DRIFT_ST242' /etc/samba/conf.d/key.conf
sed -i 's|LEGACY_DRIFT_ST242|path = /srv/smb/key|g' /etc/samba/conf.d/key.conf
cat /etc/samba/conf.d/key.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/key.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

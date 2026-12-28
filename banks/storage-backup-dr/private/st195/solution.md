```bash
grep -n 'LEGACY_DRIFT_ST195' /etc/samba/conf.d/bak.conf
sed -i 's|LEGACY_DRIFT_ST195|path = /srv/smb/bak|g' /etc/samba/conf.d/bak.conf
cat /etc/samba/conf.d/bak.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/bak.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

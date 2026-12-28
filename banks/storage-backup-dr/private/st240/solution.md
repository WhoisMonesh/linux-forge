```bash
grep -n 'LEGACY_DRIFT_ST240' /etc/samba/conf.d/inv.conf
sed -i 's|LEGACY_DRIFT_ST240|path = /srv/smb/inv|g' /etc/samba/conf.d/inv.conf
cat /etc/samba/conf.d/inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/inv.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

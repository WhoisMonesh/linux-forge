```bash
grep -n 'LEGACY_DRIFT_ST233' /etc/samba/conf.d/ha.conf
sed -i 's|LEGACY_DRIFT_ST233|path = /srv/smb/ha|g' /etc/samba/conf.d/ha.conf
cat /etc/samba/conf.d/ha.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/ha.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_ST202' /etc/samba/conf.d/calc.conf
sed -i 's|LEGACY_DRIFT_ST202|path = /srv/smb/calc|g' /etc/samba/conf.d/calc.conf
cat /etc/samba/conf.d/calc.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/calc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

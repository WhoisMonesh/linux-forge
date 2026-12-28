```bash
grep -n 'LEGACY_DRIFT_ST200' /etc/samba/conf.d/bus.conf
sed -i 's|LEGACY_DRIFT_ST200|path = /srv/smb/bus|g' /etc/samba/conf.d/bus.conf
cat /etc/samba/conf.d/bus.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/bus.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

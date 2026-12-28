```bash
grep -n 'LEGACY_DRIFT_ST232' /etc/samba/conf.d/gw.conf
sed -i 's|LEGACY_DRIFT_ST232|path = /srv/smb/gw|g' /etc/samba/conf.d/gw.conf
cat /etc/samba/conf.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/gw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

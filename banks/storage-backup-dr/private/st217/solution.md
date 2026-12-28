```bash
grep -n 'LEGACY_DRIFT_ST217' /etc/samba/conf.d/edge.conf
sed -i 's|LEGACY_DRIFT_ST217|path = /srv/smb/edge|g' /etc/samba/conf.d/edge.conf
cat /etc/samba/conf.d/edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/edge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_ST218' /etc/samba/conf.d/etl.conf
sed -i 's|LEGACY_DRIFT_ST218|path = /srv/smb/etl|g' /etc/samba/conf.d/etl.conf
cat /etc/samba/conf.d/etl.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/etl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

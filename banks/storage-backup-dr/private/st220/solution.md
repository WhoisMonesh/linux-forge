```bash
grep -n 'LEGACY_DRIFT_ST220' /etc/samba/conf.d/exp.conf
sed -i 's|LEGACY_DRIFT_ST220|path = /srv/smb/exp|g' /etc/samba/conf.d/exp.conf
cat /etc/samba/conf.d/exp.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/exp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

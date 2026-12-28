```bash
grep -n 'LEGACY_DRIFT_ST226' /etc/samba/conf.d/form.conf
sed -i 's|LEGACY_DRIFT_ST226|path = /srv/smb/form|g' /etc/samba/conf.d/form.conf
cat /etc/samba/conf.d/form.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/form.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

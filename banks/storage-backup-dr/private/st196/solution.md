```bash
grep -n 'LEGACY_DRIFT_ST196' /etc/samba/conf.d/batch.conf
sed -i 's|LEGACY_DRIFT_ST196|path = /srv/smb/batch|g' /etc/samba/conf.d/batch.conf
cat /etc/samba/conf.d/batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/batch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

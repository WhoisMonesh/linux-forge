```bash
grep -n 'LEGACY_DRIFT_ST198' /etc/samba/conf.d/blob.conf
sed -i 's|LEGACY_DRIFT_ST198|path = /srv/smb/blob|g' /etc/samba/conf.d/blob.conf
cat /etc/samba/conf.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/blob.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

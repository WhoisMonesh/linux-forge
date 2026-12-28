```bash
grep -n 'LEGACY_DRIFT_ST219' /etc/samba/conf.d/evt.conf
sed -i 's|LEGACY_DRIFT_ST219|path = /srv/smb/evt|g' /etc/samba/conf.d/evt.conf
cat /etc/samba/conf.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/evt.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

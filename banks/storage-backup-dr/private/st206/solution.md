```bash
grep -n 'LEGACY_DRIFT_ST206' /etc/samba/conf.d/chat.conf
sed -i 's|LEGACY_DRIFT_ST206|path = /srv/smb/chat|g' /etc/samba/conf.d/chat.conf
cat /etc/samba/conf.d/chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/chat.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

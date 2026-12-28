```bash
grep -n 'LEGACY_DRIFT_ST245' /etc/samba/conf.d/mail.conf
sed -i 's|LEGACY_DRIFT_ST245|path = /srv/smb/mail|g' /etc/samba/conf.d/mail.conf
cat /etc/samba/conf.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/mail.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

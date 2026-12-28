```bash
grep -n 'LEGACY_DRIFT_ST212' /etc/samba/conf.d/cron.conf
sed -i 's|LEGACY_DRIFT_ST212|path = /srv/smb/cron|g' /etc/samba/conf.d/cron.conf
cat /etc/samba/conf.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/cron.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

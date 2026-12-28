```bash
grep -n 'LEGACY_DRIFT_ST194' /etc/samba/conf.d/auto.conf
sed -i 's|LEGACY_DRIFT_ST194|path = /srv/smb/auto|g' /etc/samba/conf.d/auto.conf
cat /etc/samba/conf.d/auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/auto.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

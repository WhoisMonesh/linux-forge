```bash
grep -n 'LEGACY_DRIFT_ST224' /etc/samba/conf.d/flag.conf
sed -i 's|LEGACY_DRIFT_ST224|path = /srv/smb/flag|g' /etc/samba/conf.d/flag.conf
cat /etc/samba/conf.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/flag.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

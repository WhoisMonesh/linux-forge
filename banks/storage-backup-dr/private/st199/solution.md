```bash
grep -n 'LEGACY_DRIFT_ST199' /etc/samba/conf.d/boot.conf
sed -i 's|LEGACY_DRIFT_ST199|path = /srv/smb/boot|g' /etc/samba/conf.d/boot.conf
cat /etc/samba/conf.d/boot.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/boot.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

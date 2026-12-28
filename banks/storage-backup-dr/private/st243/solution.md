```bash
grep -n 'LEGACY_DRIFT_ST243' /etc/samba/conf.d/kiosk.conf
sed -i 's|LEGACY_DRIFT_ST243|path = /srv/smb/kiosk|g' /etc/samba/conf.d/kiosk.conf
cat /etc/samba/conf.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/kiosk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_ST203' /etc/samba/conf.d/cart.conf
sed -i 's|LEGACY_DRIFT_ST203|path = /srv/smb/cart|g' /etc/samba/conf.d/cart.conf
cat /etc/samba/conf.d/cart.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/cart.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

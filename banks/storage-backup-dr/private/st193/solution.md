```bash
grep -n 'LEGACY_DRIFT_ST193' /etc/samba/conf.d/auth.conf
sed -i 's|LEGACY_DRIFT_ST193|path = /srv/smb/auth|g' /etc/samba/conf.d/auth.conf
cat /etc/samba/conf.d/auth.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/auth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

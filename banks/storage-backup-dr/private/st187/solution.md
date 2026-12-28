```bash
grep -n 'LEGACY_DRIFT_ST187' /etc/samba/conf.d/acct.conf
sed -i 's|LEGACY_DRIFT_ST187|path = /srv/smb/acct|g' /etc/samba/conf.d/acct.conf
cat /etc/samba/conf.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/acct.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

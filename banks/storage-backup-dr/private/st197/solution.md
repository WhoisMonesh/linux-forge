```bash
grep -n 'LEGACY_DRIFT_ST197' /etc/samba/conf.d/bill.conf
sed -i 's|LEGACY_DRIFT_ST197|path = /srv/smb/bill|g' /etc/samba/conf.d/bill.conf
cat /etc/samba/conf.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/bill.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_ED116' /etc/dovecot/conf.d/90-inv.conf
sed -i 's|LEGACY_DRIFT_ED116|namespace inv|g' /etc/dovecot/conf.d/90-inv.conf
cat /etc/dovecot/conf.d/90-inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-inv.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

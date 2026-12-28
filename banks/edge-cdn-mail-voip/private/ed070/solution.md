```bash
grep -n 'LEGACY_DRIFT_ED070' /etc/dovecot/conf.d/90-auto.conf
sed -i 's|LEGACY_DRIFT_ED070|namespace auto|g' /etc/dovecot/conf.d/90-auto.conf
cat /etc/dovecot/conf.d/90-auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-auto.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

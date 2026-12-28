```bash
grep -n 'LEGACY_DRIFT_ED078' /etc/dovecot/conf.d/90-calc.conf
sed -i 's|LEGACY_DRIFT_ED078|namespace calc|g' /etc/dovecot/conf.d/90-calc.conf
cat /etc/dovecot/conf.d/90-calc.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-calc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

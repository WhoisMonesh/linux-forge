```bash
grep -n 'LEGACY_DRIFT_ED083' /etc/dovecot/conf.d/90-ci.conf
sed -i 's|LEGACY_DRIFT_ED083|namespace ci|g' /etc/dovecot/conf.d/90-ci.conf
cat /etc/dovecot/conf.d/90-ci.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-ci.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_ED094' /etc/dovecot/conf.d/90-etl.conf
sed -i 's|LEGACY_DRIFT_ED094|namespace etl|g' /etc/dovecot/conf.d/90-etl.conf
cat /etc/dovecot/conf.d/90-etl.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-etl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

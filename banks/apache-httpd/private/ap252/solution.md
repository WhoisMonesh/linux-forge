```bash
grep -n 'LEGACY_DRIFT_AP252' /etc/apache2/conf-available/sec-catalog.conf
sed -i 's|LEGACY_DRIFT_AP252|Options -Indexes|g' /etc/apache2/conf-available/sec-catalog.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-catalog.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

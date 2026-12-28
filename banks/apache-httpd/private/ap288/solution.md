```bash
grep -n 'LEGACY_DRIFT_AP288' /etc/apache2/conf-available/sec-legal.conf
sed -i 's|LEGACY_DRIFT_AP288|Options -Indexes|g' /etc/apache2/conf-available/sec-legal.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-legal.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

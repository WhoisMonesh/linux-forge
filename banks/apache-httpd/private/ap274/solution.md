```bash
grep -n 'LEGACY_DRIFT_AP274' /etc/apache2/conf-available/sec-gateway.conf
sed -i 's|LEGACY_DRIFT_AP274|Options -Indexes|g' /etc/apache2/conf-available/sec-gateway.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-gateway.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

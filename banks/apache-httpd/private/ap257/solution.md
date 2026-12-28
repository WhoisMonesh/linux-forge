```bash
grep -n 'LEGACY_DRIFT_AP257' /etc/apache2/conf-available/sec-config.conf
sed -i 's|LEGACY_DRIFT_AP257|Options -Indexes|g' /etc/apache2/conf-available/sec-config.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-config.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

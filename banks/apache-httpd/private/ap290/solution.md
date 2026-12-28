```bash
grep -n 'LEGACY_DRIFT_AP290' /etc/apache2/conf-available/sec-loyalty.conf
sed -i 's|LEGACY_DRIFT_AP290|Options -Indexes|g' /etc/apache2/conf-available/sec-loyalty.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-loyalty.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

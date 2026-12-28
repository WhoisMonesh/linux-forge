```bash
grep -n 'LEGACY_DRIFT_AP200' /etc/apache2/conf-available/rewrite-data.conf
sed -i 's|LEGACY_DRIFT_AP200|https://data.corp.internal/|g' /etc/apache2/conf-available/rewrite-data.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

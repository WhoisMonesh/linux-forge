```bash
grep -n 'LEGACY_DRIFT_AP228' /etc/apache2/conf-available/rewrite-legal.conf
sed -i 's|LEGACY_DRIFT_AP228|https://legal.corp.internal/|g' /etc/apache2/conf-available/rewrite-legal.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-legal.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

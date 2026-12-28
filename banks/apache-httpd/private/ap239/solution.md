```bash
grep -n 'LEGACY_DRIFT_AP239' /etc/apache2/conf-available/rewrite-orders.conf
sed -i 's|LEGACY_DRIFT_AP239|https://orders.corp.internal/|g' /etc/apache2/conf-available/rewrite-orders.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-orders.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

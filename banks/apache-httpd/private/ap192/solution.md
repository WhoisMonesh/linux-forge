```bash
grep -n 'LEGACY_DRIFT_AP192' /etc/apache2/conf-available/rewrite-catalog.conf
sed -i 's|LEGACY_DRIFT_AP192|https://catalog.corp.internal/|g' /etc/apache2/conf-available/rewrite-catalog.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-catalog.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

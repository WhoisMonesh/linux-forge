```bash
grep -n 'LEGACY_DRIFT_AP206' /etc/apache2/conf-available/rewrite-export.conf
sed -i 's|LEGACY_DRIFT_AP206|https://export.corp.internal/|g' /etc/apache2/conf-available/rewrite-export.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-export.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_AP199' /etc/apache2/conf-available/rewrite-dashboard.conf
sed -i 's|LEGACY_DRIFT_AP199|https://dashboard.corp.internal/|g' /etc/apache2/conf-available/rewrite-dashboard.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-dashboard.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

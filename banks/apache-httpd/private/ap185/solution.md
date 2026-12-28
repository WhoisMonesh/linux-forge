```bash
grep -n 'LEGACY_DRIFT_AP185' /etc/apache2/conf-available/rewrite-assets.conf
sed -i 's|LEGACY_DRIFT_AP185|https://assets.corp.internal/|g' /etc/apache2/conf-available/rewrite-assets.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-assets.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_AP235' /etc/apache2/conf-available/rewrite-metrics.conf
sed -i 's|LEGACY_DRIFT_AP235|https://metrics.corp.internal/|g' /etc/apache2/conf-available/rewrite-metrics.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-metrics.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_AP205' /etc/apache2/conf-available/rewrite-events.conf
sed -i 's|LEGACY_DRIFT_AP205|https://events.corp.internal/|g' /etc/apache2/conf-available/rewrite-events.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-events.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

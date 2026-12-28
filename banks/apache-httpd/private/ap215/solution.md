```bash
grep -n 'LEGACY_DRIFT_AP215' /etc/apache2/conf-available/rewrite-geo.conf
sed -i 's|LEGACY_DRIFT_AP215|https://geo.corp.internal/|g' /etc/apache2/conf-available/rewrite-geo.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

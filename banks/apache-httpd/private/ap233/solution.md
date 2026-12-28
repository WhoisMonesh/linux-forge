```bash
grep -n 'LEGACY_DRIFT_AP233' /etc/apache2/conf-available/rewrite-media.conf
sed -i 's|LEGACY_DRIFT_AP233|https://media.corp.internal/|g' /etc/apache2/conf-available/rewrite-media.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-media.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

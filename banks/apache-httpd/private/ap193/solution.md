```bash
grep -n 'LEGACY_DRIFT_AP193' /etc/apache2/conf-available/rewrite-cdn.conf
sed -i 's|LEGACY_DRIFT_AP193|https://cdn.corp.internal/|g' /etc/apache2/conf-available/rewrite-cdn.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-cdn.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

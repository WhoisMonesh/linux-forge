```bash
grep -n 'LEGACY_DRIFT_AP238' /etc/apache2/conf-available/rewrite-oauth.conf
sed -i 's|LEGACY_DRIFT_AP238|https://oauth.corp.internal/|g' /etc/apache2/conf-available/rewrite-oauth.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-oauth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

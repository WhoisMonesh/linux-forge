```bash
grep -n 'LEGACY_DRIFT_AP181' /etc/apache2/conf-available/rewrite-accounts.conf
sed -i 's|LEGACY_DRIFT_AP181|https://accounts.corp.internal/|g' /etc/apache2/conf-available/rewrite-accounts.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-accounts.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

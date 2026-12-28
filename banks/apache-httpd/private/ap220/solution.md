```bash
grep -n 'LEGACY_DRIFT_AP220' /etc/apache2/conf-available/rewrite-identity.conf
sed -i 's|LEGACY_DRIFT_AP220|https://identity.corp.internal/|g' /etc/apache2/conf-available/rewrite-identity.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-identity.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_AP188' /etc/apache2/conf-available/rewrite-billing.conf
sed -i 's|LEGACY_DRIFT_AP188|https://billing.corp.internal/|g' /etc/apache2/conf-available/rewrite-billing.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-billing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

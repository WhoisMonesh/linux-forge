```bash
grep -n 'LEGACY_DRIFT_AP198' /etc/apache2/conf-available/rewrite-crm.conf
sed -i 's|LEGACY_DRIFT_AP198|https://crm.corp.internal/|g' /etc/apache2/conf-available/rewrite-crm.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

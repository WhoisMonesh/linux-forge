```bash
grep -n 'LEGACY_DRIFT_AP204' /etc/apache2/conf-available/rewrite-erp.conf
sed -i 's|LEGACY_DRIFT_AP204|https://erp.corp.internal/|g' /etc/apache2/conf-available/rewrite-erp.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-erp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_AP240' /etc/apache2/conf-available/rewrite-partner.conf
sed -i 's|LEGACY_DRIFT_AP240|https://partner.corp.internal/|g' /etc/apache2/conf-available/rewrite-partner.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-partner.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

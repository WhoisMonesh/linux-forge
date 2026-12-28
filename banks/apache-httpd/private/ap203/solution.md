```bash
grep -n 'LEGACY_DRIFT_AP203' /etc/apache2/conf-available/rewrite-email.conf
sed -i 's|LEGACY_DRIFT_AP203|https://email.corp.internal/|g' /etc/apache2/conf-available/rewrite-email.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-email.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_AP202' /etc/apache2/conf-available/rewrite-downloads.conf
sed -i 's|LEGACY_DRIFT_AP202|https://downloads.corp.internal/|g' /etc/apache2/conf-available/rewrite-downloads.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-downloads.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_AP196' /etc/apache2/conf-available/rewrite-cms.conf
sed -i 's|LEGACY_DRIFT_AP196|https://cms.corp.internal/|g' /etc/apache2/conf-available/rewrite-cms.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-cms.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

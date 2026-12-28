```bash
grep -n 'LEGACY_DRIFT_AP266' /etc/apache2/conf-available/sec-export.conf
sed -i 's|LEGACY_DRIFT_AP266|Options -Indexes|g' /etc/apache2/conf-available/sec-export.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-export.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

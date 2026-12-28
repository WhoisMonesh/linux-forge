```bash
grep -n 'LEGACY_DRIFT_AP297' /etc/apache2/conf-available/sec-notify.conf
sed -i 's|LEGACY_DRIFT_AP297|Options -Indexes|g' /etc/apache2/conf-available/sec-notify.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-notify.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'LEGACY_DRIFT_AP247' /etc/apache2/conf-available/sec-auth.conf
sed -i 's|LEGACY_DRIFT_AP247|Options -Indexes|g' /etc/apache2/conf-available/sec-auth.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-auth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

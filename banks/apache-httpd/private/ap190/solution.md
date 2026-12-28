```bash
grep -n 'LEGACY_DRIFT_AP190' /etc/apache2/conf-available/rewrite-booking.conf
sed -i 's|LEGACY_DRIFT_AP190|https://booking.corp.internal/|g' /etc/apache2/conf-available/rewrite-booking.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-booking.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

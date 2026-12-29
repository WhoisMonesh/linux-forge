```bash
grep -n 'old_apache_directive' /etc/apache2/conf-available/rewrite-booking.conf
sed -i 's|old_apache_directive|https://booking.corp.internal/|g' /etc/apache2/conf-available/rewrite-booking.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-booking.conf` contained a drifted/misconfigured value (`old_apache_directive`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'old_apache_directive' /etc/apache2/conf-available/sec-partner.conf
sed -i 's|old_apache_directive|Options -Indexes|g' /etc/apache2/conf-available/sec-partner.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/sec-partner.conf` contained a drifted/misconfigured value (`old_apache_directive`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'old_apache_directive' /etc/apache2/conf-available/rewrite-members.conf
sed -i 's|old_apache_directive|https://members.corp.internal/|g' /etc/apache2/conf-available/rewrite-members.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-members.conf` contained a drifted/misconfigured value (`old_apache_directive`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

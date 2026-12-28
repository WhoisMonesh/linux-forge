```bash
grep -n 'STALE_ADDR_AP083' /etc/apache2/conf-available/proxy-email.conf
sed -i 's|STALE_ADDR_AP083|127.0.0.1:9222/email|g' /etc/apache2/conf-available/proxy-email.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-email.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

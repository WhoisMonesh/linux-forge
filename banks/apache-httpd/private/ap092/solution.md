```bash
grep -n 'STALE_ADDR_AP092' /etc/apache2/conf-available/proxy-forum.conf
sed -i 's|STALE_ADDR_AP092|127.0.0.1:9231/forum|g' /etc/apache2/conf-available/proxy-forum.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-forum.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

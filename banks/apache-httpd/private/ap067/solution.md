```bash
grep -n 'STALE_ADDR_AP067' /etc/apache2/conf-available/proxy-auth.conf
sed -i 's|STALE_ADDR_AP067|127.0.0.1:9206/auth|g' /etc/apache2/conf-available/proxy-auth.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-auth.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

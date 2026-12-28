```bash
grep -n 'STALE_ADDR_AP071' /etc/apache2/conf-available/proxy-cart.conf
sed -i 's|STALE_ADDR_AP071|127.0.0.1:9210/cart|g' /etc/apache2/conf-available/proxy-cart.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-cart.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

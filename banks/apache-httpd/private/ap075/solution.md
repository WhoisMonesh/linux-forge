```bash
grep -n 'STALE_ADDR_AP075' /etc/apache2/conf-available/proxy-checkout.conf
sed -i 's|STALE_ADDR_AP075|127.0.0.1:9214/checkout|g' /etc/apache2/conf-available/proxy-checkout.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-checkout.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

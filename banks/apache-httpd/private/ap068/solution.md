```bash
grep -n 'STALE_ADDR_AP068' /etc/apache2/conf-available/proxy-billing.conf
sed -i 's|STALE_ADDR_AP068|127.0.0.1:9207/billing|g' /etc/apache2/conf-available/proxy-billing.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-billing.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

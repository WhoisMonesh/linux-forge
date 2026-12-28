```bash
grep -n 'STALE_ADDR_AP120' /etc/apache2/conf-available/proxy-partner.conf
sed -i 's|STALE_ADDR_AP120|127.0.0.1:9259/partner|g' /etc/apache2/conf-available/proxy-partner.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-partner.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

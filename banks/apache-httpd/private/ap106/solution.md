```bash
grep -n 'STALE_ADDR_AP106' /etc/apache2/conf-available/proxy-kiosk.conf
sed -i 's|STALE_ADDR_AP106|127.0.0.1:9245/kiosk|g' /etc/apache2/conf-available/proxy-kiosk.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-kiosk.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

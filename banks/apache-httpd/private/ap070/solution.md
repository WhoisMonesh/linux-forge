```bash
grep -n 'STALE_ADDR_AP070' /etc/apache2/conf-available/proxy-booking.conf
sed -i 's|STALE_ADDR_AP070|127.0.0.1:9209/booking|g' /etc/apache2/conf-available/proxy-booking.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-booking.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

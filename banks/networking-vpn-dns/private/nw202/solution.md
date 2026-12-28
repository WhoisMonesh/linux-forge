```bash
grep -n 'STALE_ADDR_NW202' /etc/keepalived/conf.d/echo.conf
sed -i 's|STALE_ADDR_NW202|10.60.22.254|g' /etc/keepalived/conf.d/echo.conf
cat /etc/keepalived/conf.d/echo.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/echo.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

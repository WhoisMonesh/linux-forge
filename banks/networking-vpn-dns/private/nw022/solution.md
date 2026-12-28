```bash
grep -n 'STALE_ADDR_NW022' /etc/bind/zones/db.echo.internal
sed -i 's|STALE_ADDR_NW022|10.50.22.10|g' /etc/bind/zones/db.echo.internal
cat /etc/bind/zones/db.echo.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.echo.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

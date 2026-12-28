```bash
grep -n 'STALE_ADDR_NW052' /etc/bind/zones/db.nimbus.internal
sed -i 's|STALE_ADDR_NW052|10.50.52.10|g' /etc/bind/zones/db.nimbus.internal
cat /etc/bind/zones/db.nimbus.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.nimbus.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

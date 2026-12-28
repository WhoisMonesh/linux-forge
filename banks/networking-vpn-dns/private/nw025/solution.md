```bash
grep -n 'STALE_ADDR_NW025' /etc/bind/zones/db.falcon.internal
sed -i 's|STALE_ADDR_NW025|10.50.25.10|g' /etc/bind/zones/db.falcon.internal
cat /etc/bind/zones/db.falcon.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.falcon.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'STALE_ADDR_NW041' /etc/bind/zones/db.lantern.internal
sed -i 's|STALE_ADDR_NW041|10.50.41.10|g' /etc/bind/zones/db.lantern.internal
cat /etc/bind/zones/db.lantern.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.lantern.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

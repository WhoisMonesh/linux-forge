```bash
grep -n 'STALE_ADDR_NW040' /etc/bind/zones/db.kite.internal
sed -i 's|STALE_ADDR_NW040|10.50.40.10|g' /etc/bind/zones/db.kite.internal
cat /etc/bind/zones/db.kite.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.kite.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

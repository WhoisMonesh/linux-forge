```bash
grep -n 'STALE_ADDR_NW023' /etc/bind/zones/db.edge.internal
sed -i 's|STALE_ADDR_NW023|10.50.23.10|g' /etc/bind/zones/db.edge.internal
cat /etc/bind/zones/db.edge.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.edge.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

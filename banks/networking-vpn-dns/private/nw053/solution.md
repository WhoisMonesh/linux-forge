```bash
grep -n 'STALE_ADDR_NW053' /etc/bind/zones/db.node.internal
sed -i 's|STALE_ADDR_NW053|10.50.53.10|g' /etc/bind/zones/db.node.internal
cat /etc/bind/zones/db.node.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.node.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

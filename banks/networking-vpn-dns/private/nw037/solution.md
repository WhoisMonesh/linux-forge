```bash
grep -n 'STALE_ADDR_NW037' /etc/bind/zones/db.jade.internal
sed -i 's|STALE_ADDR_NW037|10.50.37.10|g' /etc/bind/zones/db.jade.internal
cat /etc/bind/zones/db.jade.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.jade.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

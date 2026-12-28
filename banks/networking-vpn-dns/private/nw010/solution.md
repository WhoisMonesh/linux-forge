```bash
grep -n 'STALE_ADDR_NW010' /etc/bind/zones/db.atlas.internal
sed -i 's|STALE_ADDR_NW010|10.50.10.10|g' /etc/bind/zones/db.atlas.internal
cat /etc/bind/zones/db.atlas.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.atlas.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

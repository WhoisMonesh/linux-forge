```bash
grep -n 'STALE_ADDR_NW047' /etc/bind/zones/db.meadow.internal
sed -i 's|STALE_ADDR_NW047|10.50.47.10|g' /etc/bind/zones/db.meadow.internal
cat /etc/bind/zones/db.meadow.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.meadow.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

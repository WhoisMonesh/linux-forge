```bash
grep -n 'STALE_ADDR_NW004' /etc/bind/zones/db.delta.internal
sed -i 's|STALE_ADDR_NW004|10.50.4.10|g' /etc/bind/zones/db.delta.internal
cat /etc/bind/zones/db.delta.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.delta.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'STALE_ADDR_NW036' /etc/bind/zones/db.iron.internal
sed -i 's|STALE_ADDR_NW036|10.50.36.10|g' /etc/bind/zones/db.iron.internal
cat /etc/bind/zones/db.iron.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.iron.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

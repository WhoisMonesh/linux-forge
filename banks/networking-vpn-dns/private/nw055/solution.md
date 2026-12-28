```bash
grep -n 'STALE_ADDR_NW055' /etc/bind/zones/db.oasis.internal
sed -i 's|STALE_ADDR_NW055|10.50.55.10|g' /etc/bind/zones/db.oasis.internal
cat /etc/bind/zones/db.oasis.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.oasis.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

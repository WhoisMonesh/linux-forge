```bash
grep -n 'STALE_ADDR_NW029' /etc/bind/zones/db.frost.internal
sed -i 's|STALE_ADDR_NW029|10.50.29.10|g' /etc/bind/zones/db.frost.internal
cat /etc/bind/zones/db.frost.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.frost.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

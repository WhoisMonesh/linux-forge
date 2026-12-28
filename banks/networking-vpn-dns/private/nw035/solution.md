```bash
grep -n 'STALE_ADDR_NW035' /etc/bind/zones/db.horizon.internal
sed -i 's|STALE_ADDR_NW035|10.50.35.10|g' /etc/bind/zones/db.horizon.internal
cat /etc/bind/zones/db.horizon.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.horizon.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

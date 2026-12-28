```bash
grep -n 'STALE_ADDR_NW027' /etc/bind/zones/db.flare.internal
sed -i 's|STALE_ADDR_NW027|10.50.27.10|g' /etc/bind/zones/db.flare.internal
cat /etc/bind/zones/db.flare.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.flare.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

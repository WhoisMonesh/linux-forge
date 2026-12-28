```bash
grep -n 'STALE_ADDR_NW009' /etc/bind/zones/db.apex.internal
sed -i 's|STALE_ADDR_NW009|10.50.9.10|g' /etc/bind/zones/db.apex.internal
cat /etc/bind/zones/db.apex.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.apex.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

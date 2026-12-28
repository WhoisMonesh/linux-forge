```bash
grep -n 'STALE_ADDR_NW058' /etc/bind/zones/db.origin.internal
sed -i 's|STALE_ADDR_NW058|10.50.58.10|g' /etc/bind/zones/db.origin.internal
cat /etc/bind/zones/db.origin.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.origin.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

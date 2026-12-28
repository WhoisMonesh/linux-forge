```bash
grep -n 'STALE_ADDR_NW054' /etc/bind/zones/db.nova.internal
sed -i 's|STALE_ADDR_NW054|10.50.54.10|g' /etc/bind/zones/db.nova.internal
cat /etc/bind/zones/db.nova.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.nova.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

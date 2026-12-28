```bash
grep -n 'STALE_ADDR_NW033' /etc/bind/zones/db.harbor.internal
sed -i 's|STALE_ADDR_NW033|10.50.33.10|g' /etc/bind/zones/db.harbor.internal
cat /etc/bind/zones/db.harbor.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.harbor.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

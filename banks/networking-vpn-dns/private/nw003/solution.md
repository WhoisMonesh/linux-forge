```bash
grep -n 'STALE_ADDR_NW003' /etc/bind/zones/db.gamma.internal
sed -i 's|STALE_ADDR_NW003|10.50.3.10|g' /etc/bind/zones/db.gamma.internal
cat /etc/bind/zones/db.gamma.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.gamma.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

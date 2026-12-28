```bash
grep -n 'STALE_ADDR_NW001' /etc/bind/zones/db.alpha.internal
sed -i 's|STALE_ADDR_NW001|10.50.1.10|g' /etc/bind/zones/db.alpha.internal
cat /etc/bind/zones/db.alpha.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.alpha.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

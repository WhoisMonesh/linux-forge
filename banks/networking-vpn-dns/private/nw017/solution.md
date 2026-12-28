```bash
grep -n 'STALE_ADDR_NW017' /etc/bind/zones/db.cobalt.internal
sed -i 's|STALE_ADDR_NW017|10.50.17.10|g' /etc/bind/zones/db.cobalt.internal
cat /etc/bind/zones/db.cobalt.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.cobalt.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

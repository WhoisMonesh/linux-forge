```bash
grep -n 'STALE_ADDR_NW019' /etc/bind/zones/db.core.internal
sed -i 's|STALE_ADDR_NW019|10.50.19.10|g' /etc/bind/zones/db.core.internal
cat /etc/bind/zones/db.core.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.core.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

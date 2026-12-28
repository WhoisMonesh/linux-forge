```bash
grep -n 'STALE_ADDR_NW012' /etc/bind/zones/db.bridge.internal
sed -i 's|STALE_ADDR_NW012|10.50.12.10|g' /etc/bind/zones/db.bridge.internal
cat /etc/bind/zones/db.bridge.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.bridge.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

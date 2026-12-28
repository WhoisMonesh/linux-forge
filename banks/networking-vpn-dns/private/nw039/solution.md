```bash
grep -n 'STALE_ADDR_NW039' /etc/bind/zones/db.kernel.internal
sed -i 's|STALE_ADDR_NW039|10.50.39.10|g' /etc/bind/zones/db.kernel.internal
cat /etc/bind/zones/db.kernel.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.kernel.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'STALE_ADDR_NW049' /etc/bind/zones/db.mesh.internal
sed -i 's|STALE_ADDR_NW049|10.50.49.10|g' /etc/bind/zones/db.mesh.internal
cat /etc/bind/zones/db.mesh.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.mesh.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

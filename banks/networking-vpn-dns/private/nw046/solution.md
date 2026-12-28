```bash
grep -n 'STALE_ADDR_NW046' /etc/bind/zones/db.matrix.internal
sed -i 's|STALE_ADDR_NW046|10.50.46.10|g' /etc/bind/zones/db.matrix.internal
cat /etc/bind/zones/db.matrix.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.matrix.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

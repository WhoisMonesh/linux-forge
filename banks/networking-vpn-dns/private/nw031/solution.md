```bash
grep -n 'STALE_ADDR_NW031' /etc/bind/zones/db.glide.internal
sed -i 's|STALE_ADDR_NW031|10.50.31.10|g' /etc/bind/zones/db.glide.internal
cat /etc/bind/zones/db.glide.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.glide.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

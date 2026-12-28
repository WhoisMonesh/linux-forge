```bash
grep -n 'STALE_ADDR_NW059' /etc/bind/zones/db.oxide.internal
sed -i 's|STALE_ADDR_NW059|10.50.59.10|g' /etc/bind/zones/db.oxide.internal
cat /etc/bind/zones/db.oxide.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.oxide.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

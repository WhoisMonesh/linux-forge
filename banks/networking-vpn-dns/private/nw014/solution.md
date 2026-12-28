```bash
grep -n 'STALE_ADDR_NW014' /etc/bind/zones/db.cedar.internal
sed -i 's|STALE_ADDR_NW014|10.50.14.10|g' /etc/bind/zones/db.cedar.internal
cat /etc/bind/zones/db.cedar.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.cedar.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

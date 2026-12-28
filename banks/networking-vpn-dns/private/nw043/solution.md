```bash
grep -n 'STALE_ADDR_NW043' /etc/bind/zones/db.legacy.internal
sed -i 's|STALE_ADDR_NW043|10.50.43.10|g' /etc/bind/zones/db.legacy.internal
cat /etc/bind/zones/db.legacy.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.legacy.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

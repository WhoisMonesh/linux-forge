```bash
grep -n 'STALE_ADDR_NW056' /etc/bind/zones/db.onyx.internal
sed -i 's|STALE_ADDR_NW056|10.50.56.10|g' /etc/bind/zones/db.onyx.internal
cat /etc/bind/zones/db.onyx.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.onyx.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

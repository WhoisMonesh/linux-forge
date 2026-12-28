```bash
grep -n 'STALE_ADDR_NW032' /etc/bind/zones/db.granite.internal
sed -i 's|STALE_ADDR_NW032|10.50.32.10|g' /etc/bind/zones/db.granite.internal
cat /etc/bind/zones/db.granite.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.granite.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

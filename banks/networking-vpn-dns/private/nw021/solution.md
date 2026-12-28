```bash
grep -n 'STALE_ADDR_NW021' /etc/bind/zones/db.drift.internal
sed -i 's|STALE_ADDR_NW021|10.50.21.10|g' /etc/bind/zones/db.drift.internal
cat /etc/bind/zones/db.drift.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.drift.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

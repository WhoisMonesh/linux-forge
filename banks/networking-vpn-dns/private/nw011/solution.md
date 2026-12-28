```bash
grep -n 'STALE_ADDR_NW011' /etc/bind/zones/db.beacon.internal
sed -i 's|STALE_ADDR_NW011|10.50.11.10|g' /etc/bind/zones/db.beacon.internal
cat /etc/bind/zones/db.beacon.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.beacon.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

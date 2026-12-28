```bash
grep -n 'STALE_ADDR_NW018' /etc/bind/zones/db.comet.internal
sed -i 's|STALE_ADDR_NW018|10.50.18.10|g' /etc/bind/zones/db.comet.internal
cat /etc/bind/zones/db.comet.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.comet.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

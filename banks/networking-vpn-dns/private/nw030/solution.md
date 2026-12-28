```bash
grep -n 'STALE_ADDR_NW030' /etc/bind/zones/db.fusion.internal
sed -i 's|STALE_ADDR_NW030|10.50.30.10|g' /etc/bind/zones/db.fusion.internal
cat /etc/bind/zones/db.fusion.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.fusion.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'STALE_ADDR_NW006' /etc/bind/zones/db.zeta.internal
sed -i 's|STALE_ADDR_NW006|10.50.6.10|g' /etc/bind/zones/db.zeta.internal
cat /etc/bind/zones/db.zeta.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.zeta.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

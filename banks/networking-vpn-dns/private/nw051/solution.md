```bash
grep -n 'STALE_ADDR_NW051' /etc/bind/zones/db.nexus.internal
sed -i 's|STALE_ADDR_NW051|10.50.51.10|g' /etc/bind/zones/db.nexus.internal
cat /etc/bind/zones/db.nexus.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.nexus.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

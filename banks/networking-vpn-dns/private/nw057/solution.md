```bash
grep -n 'STALE_ADDR_NW057' /etc/bind/zones/db.orbit.internal
sed -i 's|STALE_ADDR_NW057|10.50.57.10|g' /etc/bind/zones/db.orbit.internal
cat /etc/bind/zones/db.orbit.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.orbit.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

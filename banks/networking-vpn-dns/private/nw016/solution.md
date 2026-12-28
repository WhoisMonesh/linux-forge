```bash
grep -n 'STALE_ADDR_NW016' /etc/bind/zones/db.cloud.internal
sed -i 's|STALE_ADDR_NW016|10.50.16.10|g' /etc/bind/zones/db.cloud.internal
cat /etc/bind/zones/db.cloud.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.cloud.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

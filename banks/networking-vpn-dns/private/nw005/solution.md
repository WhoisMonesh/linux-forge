```bash
grep -n 'STALE_ADDR_NW005' /etc/bind/zones/db.epsilon.internal
sed -i 's|STALE_ADDR_NW005|10.50.5.10|g' /etc/bind/zones/db.epsilon.internal
cat /etc/bind/zones/db.epsilon.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.epsilon.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

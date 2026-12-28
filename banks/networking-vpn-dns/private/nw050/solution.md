```bash
grep -n 'STALE_ADDR_NW050' /etc/bind/zones/db.meteor.internal
sed -i 's|STALE_ADDR_NW050|10.50.50.10|g' /etc/bind/zones/db.meteor.internal
cat /etc/bind/zones/db.meteor.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.meteor.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

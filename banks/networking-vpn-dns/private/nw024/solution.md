```bash
grep -n 'STALE_ADDR_NW024' /etc/bind/zones/db.ember.internal
sed -i 's|STALE_ADDR_NW024|10.50.24.10|g' /etc/bind/zones/db.ember.internal
cat /etc/bind/zones/db.ember.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.ember.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

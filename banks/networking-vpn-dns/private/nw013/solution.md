```bash
grep -n 'STALE_ADDR_NW013' /etc/bind/zones/db.carbon.internal
sed -i 's|STALE_ADDR_NW013|10.50.13.10|g' /etc/bind/zones/db.carbon.internal
cat /etc/bind/zones/db.carbon.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.carbon.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

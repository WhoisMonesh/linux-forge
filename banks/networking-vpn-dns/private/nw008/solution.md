```bash
grep -n 'STALE_ADDR_NW008' /etc/bind/zones/db.omega.internal
sed -i 's|STALE_ADDR_NW008|10.50.8.10|g' /etc/bind/zones/db.omega.internal
cat /etc/bind/zones/db.omega.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.omega.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

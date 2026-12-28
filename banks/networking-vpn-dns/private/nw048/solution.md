```bash
grep -n 'STALE_ADDR_NW048' /etc/bind/zones/db.mercury.internal
sed -i 's|STALE_ADDR_NW048|10.50.48.10|g' /etc/bind/zones/db.mercury.internal
cat /etc/bind/zones/db.mercury.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.mercury.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

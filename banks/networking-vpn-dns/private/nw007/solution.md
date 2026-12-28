```bash
grep -n 'STALE_ADDR_NW007' /etc/bind/zones/db.theta.internal
sed -i 's|STALE_ADDR_NW007|10.50.7.10|g' /etc/bind/zones/db.theta.internal
cat /etc/bind/zones/db.theta.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.theta.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

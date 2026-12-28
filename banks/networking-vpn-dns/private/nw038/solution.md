```bash
grep -n 'STALE_ADDR_NW038' /etc/bind/zones/db.jet.internal
sed -i 's|STALE_ADDR_NW038|10.50.38.10|g' /etc/bind/zones/db.jet.internal
cat /etc/bind/zones/db.jet.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.jet.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'STALE_ADDR_NW002' /etc/bind/zones/db.beta.internal
sed -i 's|STALE_ADDR_NW002|10.50.2.10|g' /etc/bind/zones/db.beta.internal
cat /etc/bind/zones/db.beta.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.beta.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

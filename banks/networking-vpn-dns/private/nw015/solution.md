```bash
grep -n 'STALE_ADDR_NW015' /etc/bind/zones/db.cipher.internal
sed -i 's|STALE_ADDR_NW015|10.50.15.10|g' /etc/bind/zones/db.cipher.internal
cat /etc/bind/zones/db.cipher.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.cipher.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

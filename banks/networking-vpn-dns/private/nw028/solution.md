```bash
grep -n 'STALE_ADDR_NW028' /etc/bind/zones/db.forge.internal
sed -i 's|STALE_ADDR_NW028|10.50.28.10|g' /etc/bind/zones/db.forge.internal
cat /etc/bind/zones/db.forge.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.forge.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

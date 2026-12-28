```bash
grep -n 'STALE_ADDR_NW042' /etc/bind/zones/db.lattice.internal
sed -i 's|STALE_ADDR_NW042|10.50.42.10|g' /etc/bind/zones/db.lattice.internal
cat /etc/bind/zones/db.lattice.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.lattice.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

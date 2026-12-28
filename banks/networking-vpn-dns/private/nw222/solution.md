```bash
grep -n 'STALE_ADDR_NW222' /etc/keepalived/conf.d/lattice.conf
sed -i 's|STALE_ADDR_NW222|10.60.42.254|g' /etc/keepalived/conf.d/lattice.conf
cat /etc/keepalived/conf.d/lattice.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/lattice.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

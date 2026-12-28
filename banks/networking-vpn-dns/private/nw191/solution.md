```bash
grep -n 'STALE_ADDR_NW191' /etc/keepalived/conf.d/beacon.conf
sed -i 's|STALE_ADDR_NW191|10.60.11.254|g' /etc/keepalived/conf.d/beacon.conf
cat /etc/keepalived/conf.d/beacon.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/beacon.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

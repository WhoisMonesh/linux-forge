```bash
grep -n 'STALE_ADDR_NW209' /etc/keepalived/conf.d/frost.conf
sed -i 's|STALE_ADDR_NW209|10.60.29.254|g' /etc/keepalived/conf.d/frost.conf
cat /etc/keepalived/conf.d/frost.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/frost.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

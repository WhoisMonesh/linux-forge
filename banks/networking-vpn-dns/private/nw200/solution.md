```bash
grep -n 'STALE_ADDR_NW200' /etc/keepalived/conf.d/crown.conf
sed -i 's|STALE_ADDR_NW200|10.60.20.254|g' /etc/keepalived/conf.d/crown.conf
cat /etc/keepalived/conf.d/crown.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/crown.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

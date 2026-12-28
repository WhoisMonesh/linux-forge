```bash
grep -n 'STALE_ADDR_NW203' /etc/keepalived/conf.d/edge.conf
sed -i 's|STALE_ADDR_NW203|10.60.23.254|g' /etc/keepalived/conf.d/edge.conf
cat /etc/keepalived/conf.d/edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/edge.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

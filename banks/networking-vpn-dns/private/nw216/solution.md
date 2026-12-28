```bash
grep -n 'STALE_ADDR_NW216' /etc/keepalived/conf.d/iron.conf
sed -i 's|STALE_ADDR_NW216|10.60.36.254|g' /etc/keepalived/conf.d/iron.conf
cat /etc/keepalived/conf.d/iron.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/iron.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

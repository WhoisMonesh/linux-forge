```bash
grep -n 'STALE_ADDR_NW189' /etc/keepalived/conf.d/apex.conf
sed -i 's|STALE_ADDR_NW189|10.60.9.254|g' /etc/keepalived/conf.d/apex.conf
cat /etc/keepalived/conf.d/apex.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/apex.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

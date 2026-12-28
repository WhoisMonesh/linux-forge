```bash
grep -n 'STALE_ADDR_NW239' /etc/keepalived/conf.d/oxide.conf
sed -i 's|STALE_ADDR_NW239|10.60.59.254|g' /etc/keepalived/conf.d/oxide.conf
cat /etc/keepalived/conf.d/oxide.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/oxide.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

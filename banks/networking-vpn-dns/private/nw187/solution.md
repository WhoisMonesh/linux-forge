```bash
grep -n 'STALE_ADDR_NW187' /etc/keepalived/conf.d/theta.conf
sed -i 's|STALE_ADDR_NW187|10.60.7.254|g' /etc/keepalived/conf.d/theta.conf
cat /etc/keepalived/conf.d/theta.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/theta.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'STALE_ADDR_NW238' /etc/keepalived/conf.d/origin.conf
sed -i 's|STALE_ADDR_NW238|10.60.58.254|g' /etc/keepalived/conf.d/origin.conf
cat /etc/keepalived/conf.d/origin.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/origin.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

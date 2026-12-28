```bash
grep -n 'STALE_ADDR_NW228' /etc/keepalived/conf.d/mercury.conf
sed -i 's|STALE_ADDR_NW228|10.60.48.254|g' /etc/keepalived/conf.d/mercury.conf
cat /etc/keepalived/conf.d/mercury.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/mercury.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

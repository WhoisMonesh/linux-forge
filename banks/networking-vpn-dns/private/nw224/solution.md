```bash
grep -n 'STALE_ADDR_NW224' /etc/keepalived/conf.d/lens.conf
sed -i 's|STALE_ADDR_NW224|10.60.44.254|g' /etc/keepalived/conf.d/lens.conf
cat /etc/keepalived/conf.d/lens.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/lens.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

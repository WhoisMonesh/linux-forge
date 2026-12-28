```bash
grep -n 'STALE_ADDR_NW219' /etc/keepalived/conf.d/kernel.conf
sed -i 's|STALE_ADDR_NW219|10.60.39.254|g' /etc/keepalived/conf.d/kernel.conf
cat /etc/keepalived/conf.d/kernel.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/kernel.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

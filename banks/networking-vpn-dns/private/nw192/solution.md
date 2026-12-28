```bash
grep -n 'STALE_ADDR_NW192' /etc/keepalived/conf.d/bridge.conf
sed -i 's|STALE_ADDR_NW192|10.60.12.254|g' /etc/keepalived/conf.d/bridge.conf
cat /etc/keepalived/conf.d/bridge.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/bridge.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

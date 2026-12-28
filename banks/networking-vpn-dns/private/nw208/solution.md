```bash
grep -n 'STALE_ADDR_NW208' /etc/keepalived/conf.d/forge.conf
sed -i 's|STALE_ADDR_NW208|10.60.28.254|g' /etc/keepalived/conf.d/forge.conf
cat /etc/keepalived/conf.d/forge.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/forge.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

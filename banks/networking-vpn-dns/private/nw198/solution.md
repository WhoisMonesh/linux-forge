```bash
grep -n 'STALE_ADDR_NW198' /etc/keepalived/conf.d/comet.conf
sed -i 's|STALE_ADDR_NW198|10.60.18.254|g' /etc/keepalived/conf.d/comet.conf
cat /etc/keepalived/conf.d/comet.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/comet.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

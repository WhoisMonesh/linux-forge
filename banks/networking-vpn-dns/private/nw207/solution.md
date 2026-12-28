```bash
grep -n 'STALE_ADDR_NW207' /etc/keepalived/conf.d/flare.conf
sed -i 's|STALE_ADDR_NW207|10.60.27.254|g' /etc/keepalived/conf.d/flare.conf
cat /etc/keepalived/conf.d/flare.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/flare.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

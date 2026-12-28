```bash
grep -n 'STALE_ADDR_NW215' /etc/keepalived/conf.d/horizon.conf
sed -i 's|STALE_ADDR_NW215|10.60.35.254|g' /etc/keepalived/conf.d/horizon.conf
cat /etc/keepalived/conf.d/horizon.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/horizon.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

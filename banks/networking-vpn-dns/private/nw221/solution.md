```bash
grep -n 'STALE_ADDR_NW221' /etc/keepalived/conf.d/lantern.conf
sed -i 's|STALE_ADDR_NW221|10.60.41.254|g' /etc/keepalived/conf.d/lantern.conf
cat /etc/keepalived/conf.d/lantern.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/lantern.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

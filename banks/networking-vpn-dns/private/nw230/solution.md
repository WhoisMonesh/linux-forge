```bash
grep -n 'STALE_ADDR_NW230' /etc/keepalived/conf.d/meteor.conf
sed -i 's|STALE_ADDR_NW230|10.60.50.254|g' /etc/keepalived/conf.d/meteor.conf
cat /etc/keepalived/conf.d/meteor.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/meteor.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

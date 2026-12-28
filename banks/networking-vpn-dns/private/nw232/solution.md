```bash
grep -n 'STALE_ADDR_NW232' /etc/keepalived/conf.d/nimbus.conf
sed -i 's|STALE_ADDR_NW232|10.60.52.254|g' /etc/keepalived/conf.d/nimbus.conf
cat /etc/keepalived/conf.d/nimbus.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/nimbus.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

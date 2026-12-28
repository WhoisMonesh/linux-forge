```bash
grep -n 'STALE_ADDR_NW234' /etc/keepalived/conf.d/nova.conf
sed -i 's|STALE_ADDR_NW234|10.60.54.254|g' /etc/keepalived/conf.d/nova.conf
cat /etc/keepalived/conf.d/nova.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/nova.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

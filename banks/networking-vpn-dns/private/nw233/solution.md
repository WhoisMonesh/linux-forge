```bash
grep -n 'STALE_ADDR_NW233' /etc/keepalived/conf.d/node.conf
sed -i 's|STALE_ADDR_NW233|10.60.53.254|g' /etc/keepalived/conf.d/node.conf
cat /etc/keepalived/conf.d/node.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/node.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

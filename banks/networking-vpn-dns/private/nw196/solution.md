```bash
grep -n 'STALE_ADDR_NW196' /etc/keepalived/conf.d/cloud.conf
sed -i 's|STALE_ADDR_NW196|10.60.16.254|g' /etc/keepalived/conf.d/cloud.conf
cat /etc/keepalived/conf.d/cloud.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/cloud.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

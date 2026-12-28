```bash
grep -n 'STALE_ADDR_NW193' /etc/keepalived/conf.d/carbon.conf
sed -i 's|STALE_ADDR_NW193|10.60.13.254|g' /etc/keepalived/conf.d/carbon.conf
cat /etc/keepalived/conf.d/carbon.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/carbon.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

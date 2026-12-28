```bash
grep -n 'STALE_ADDR_NW194' /etc/keepalived/conf.d/cedar.conf
sed -i 's|STALE_ADDR_NW194|10.60.14.254|g' /etc/keepalived/conf.d/cedar.conf
cat /etc/keepalived/conf.d/cedar.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/cedar.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

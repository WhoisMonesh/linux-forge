```bash
grep -n 'STALE_ADDR_NW182' /etc/keepalived/conf.d/beta.conf
sed -i 's|STALE_ADDR_NW182|10.60.2.254|g' /etc/keepalived/conf.d/beta.conf
cat /etc/keepalived/conf.d/beta.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/beta.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

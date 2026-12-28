```bash
grep -n 'STALE_ADDR_NW213' /etc/keepalived/conf.d/harbor.conf
sed -i 's|STALE_ADDR_NW213|10.60.33.254|g' /etc/keepalived/conf.d/harbor.conf
cat /etc/keepalived/conf.d/harbor.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/harbor.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

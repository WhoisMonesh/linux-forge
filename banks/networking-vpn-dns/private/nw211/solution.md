```bash
grep -n 'STALE_ADDR_NW211' /etc/keepalived/conf.d/glide.conf
sed -i 's|STALE_ADDR_NW211|10.60.31.254|g' /etc/keepalived/conf.d/glide.conf
cat /etc/keepalived/conf.d/glide.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/glide.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

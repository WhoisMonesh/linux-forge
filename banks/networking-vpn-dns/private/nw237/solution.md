```bash
grep -n 'STALE_ADDR_NW237' /etc/keepalived/conf.d/orbit.conf
sed -i 's|STALE_ADDR_NW237|10.60.57.254|g' /etc/keepalived/conf.d/orbit.conf
cat /etc/keepalived/conf.d/orbit.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/orbit.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

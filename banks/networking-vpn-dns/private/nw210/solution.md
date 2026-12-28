```bash
grep -n 'STALE_ADDR_NW210' /etc/keepalived/conf.d/fusion.conf
sed -i 's|STALE_ADDR_NW210|10.60.30.254|g' /etc/keepalived/conf.d/fusion.conf
cat /etc/keepalived/conf.d/fusion.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/fusion.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

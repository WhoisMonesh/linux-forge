```bash
grep -n 'STALE_ADDR_NW236' /etc/keepalived/conf.d/onyx.conf
sed -i 's|STALE_ADDR_NW236|10.60.56.254|g' /etc/keepalived/conf.d/onyx.conf
cat /etc/keepalived/conf.d/onyx.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/onyx.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

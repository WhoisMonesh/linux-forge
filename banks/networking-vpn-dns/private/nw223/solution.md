```bash
grep -n 'STALE_ADDR_NW223' /etc/keepalived/conf.d/legacy.conf
sed -i 's|STALE_ADDR_NW223|10.60.43.254|g' /etc/keepalived/conf.d/legacy.conf
cat /etc/keepalived/conf.d/legacy.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/legacy.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

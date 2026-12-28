```bash
grep -n 'STALE_ADDR_NW183' /etc/keepalived/conf.d/gamma.conf
sed -i 's|STALE_ADDR_NW183|10.60.3.254|g' /etc/keepalived/conf.d/gamma.conf
cat /etc/keepalived/conf.d/gamma.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/gamma.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

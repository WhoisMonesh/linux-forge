```bash
grep -n 'STALE_ADDR_NW240' /etc/keepalived/conf.d/peak.conf
sed -i 's|STALE_ADDR_NW240|10.60.60.254|g' /etc/keepalived/conf.d/peak.conf
cat /etc/keepalived/conf.d/peak.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/peak.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

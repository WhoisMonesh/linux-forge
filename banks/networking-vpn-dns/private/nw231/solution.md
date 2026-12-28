```bash
grep -n 'STALE_ADDR_NW231' /etc/keepalived/conf.d/nexus.conf
sed -i 's|STALE_ADDR_NW231|10.60.51.254|g' /etc/keepalived/conf.d/nexus.conf
cat /etc/keepalived/conf.d/nexus.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/nexus.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

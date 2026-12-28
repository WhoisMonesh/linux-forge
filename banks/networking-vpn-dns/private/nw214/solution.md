```bash
grep -n 'STALE_ADDR_NW214' /etc/keepalived/conf.d/helix.conf
sed -i 's|STALE_ADDR_NW214|10.60.34.254|g' /etc/keepalived/conf.d/helix.conf
cat /etc/keepalived/conf.d/helix.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/helix.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'STALE_ADDR_NW190' /etc/keepalived/conf.d/atlas.conf
sed -i 's|STALE_ADDR_NW190|10.60.10.254|g' /etc/keepalived/conf.d/atlas.conf
cat /etc/keepalived/conf.d/atlas.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/atlas.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

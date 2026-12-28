```bash
grep -n 'STALE_ADDR_NW217' /etc/keepalived/conf.d/jade.conf
sed -i 's|STALE_ADDR_NW217|10.60.37.254|g' /etc/keepalived/conf.d/jade.conf
cat /etc/keepalived/conf.d/jade.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/jade.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

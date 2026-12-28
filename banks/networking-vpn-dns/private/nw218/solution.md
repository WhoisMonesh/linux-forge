```bash
grep -n 'STALE_ADDR_NW218' /etc/keepalived/conf.d/jet.conf
sed -i 's|STALE_ADDR_NW218|10.60.38.254|g' /etc/keepalived/conf.d/jet.conf
cat /etc/keepalived/conf.d/jet.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/jet.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

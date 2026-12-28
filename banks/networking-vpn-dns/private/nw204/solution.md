```bash
grep -n 'STALE_ADDR_NW204' /etc/keepalived/conf.d/ember.conf
sed -i 's|STALE_ADDR_NW204|10.60.24.254|g' /etc/keepalived/conf.d/ember.conf
cat /etc/keepalived/conf.d/ember.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/ember.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

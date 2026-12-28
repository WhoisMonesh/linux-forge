```bash
grep -n 'STALE_ADDR_NW201' /etc/keepalived/conf.d/drift.conf
sed -i 's|STALE_ADDR_NW201|10.60.21.254|g' /etc/keepalived/conf.d/drift.conf
cat /etc/keepalived/conf.d/drift.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/drift.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

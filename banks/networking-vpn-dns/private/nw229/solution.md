```bash
grep -n 'STALE_ADDR_NW229' /etc/keepalived/conf.d/mesh.conf
sed -i 's|STALE_ADDR_NW229|10.60.49.254|g' /etc/keepalived/conf.d/mesh.conf
cat /etc/keepalived/conf.d/mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/mesh.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

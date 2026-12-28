```bash
grep -n 'STALE_ADDR_NW195' /etc/keepalived/conf.d/cipher.conf
sed -i 's|STALE_ADDR_NW195|10.60.15.254|g' /etc/keepalived/conf.d/cipher.conf
cat /etc/keepalived/conf.d/cipher.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/cipher.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

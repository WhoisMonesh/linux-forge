```bash
grep -n 'STALE_ADDR_NW227' /etc/keepalived/conf.d/meadow.conf
sed -i 's|STALE_ADDR_NW227|10.60.47.254|g' /etc/keepalived/conf.d/meadow.conf
cat /etc/keepalived/conf.d/meadow.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/meadow.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

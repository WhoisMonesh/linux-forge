```bash
grep -n 'STALE_ADDR_NW206' /etc/keepalived/conf.d/fiber.conf
sed -i 's|STALE_ADDR_NW206|10.60.26.254|g' /etc/keepalived/conf.d/fiber.conf
cat /etc/keepalived/conf.d/fiber.conf
```

**Root cause & fix:** The pre-staged file `/etc/keepalived/conf.d/fiber.conf` contained a drifted/misconfigured value (`STALE_ADDR_NW206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

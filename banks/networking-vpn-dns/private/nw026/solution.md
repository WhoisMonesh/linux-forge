```bash
grep -n 'STALE_ADDR_NW026' /etc/bind/zones/db.fiber.internal
sed -i 's|STALE_ADDR_NW026|10.50.26.10|g' /etc/bind/zones/db.fiber.internal
cat /etc/bind/zones/db.fiber.internal
```

**Root cause & fix:** The pre-staged file `/etc/bind/zones/db.fiber.internal` contained a drifted/misconfigured value (`STALE_ADDR_NW026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/caddy/sites/booking.caddy
sed -i 's|19999|8590|g' /etc/caddy/sites/booking.caddy
cat /etc/caddy/sites/booking.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/booking.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

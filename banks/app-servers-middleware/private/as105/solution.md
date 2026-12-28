```bash
grep -n '19999' /etc/caddy/sites/events.caddy
sed -i 's|19999|8605|g' /etc/caddy/sites/events.caddy
cat /etc/caddy/sites/events.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/events.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

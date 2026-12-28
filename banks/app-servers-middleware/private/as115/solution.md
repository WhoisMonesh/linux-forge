```bash
grep -n '19999' /etc/caddy/sites/geo.caddy
sed -i 's|19999|8615|g' /etc/caddy/sites/geo.caddy
cat /etc/caddy/sites/geo.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/geo.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

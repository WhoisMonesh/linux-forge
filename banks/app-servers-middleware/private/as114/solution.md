```bash
grep -n '19999' /etc/caddy/sites/gateway.caddy
sed -i 's|19999|8614|g' /etc/caddy/sites/gateway.caddy
cat /etc/caddy/sites/gateway.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/gateway.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

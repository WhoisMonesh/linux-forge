```bash
grep -n '19999' /etc/caddy/sites/api.caddy
sed -i 's|19999|8584|g' /etc/caddy/sites/api.caddy
cat /etc/caddy/sites/api.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/api.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

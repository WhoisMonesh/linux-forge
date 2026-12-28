```bash
grep -n '19999' /etc/caddy/sites/docs.caddy
sed -i 's|19999|8601|g' /etc/caddy/sites/docs.caddy
cat /etc/caddy/sites/docs.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/docs.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/caddy/sites/cdn.caddy
sed -i 's|19999|8593|g' /etc/caddy/sites/cdn.caddy
cat /etc/caddy/sites/cdn.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/cdn.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/caddy/sites/export.caddy
sed -i 's|19999|8606|g' /etc/caddy/sites/export.caddy
cat /etc/caddy/sites/export.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/export.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

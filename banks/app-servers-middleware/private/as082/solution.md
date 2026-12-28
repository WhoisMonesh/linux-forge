```bash
grep -n '19999' /etc/caddy/sites/admin.caddy
sed -i 's|19999|8582|g' /etc/caddy/sites/admin.caddy
cat /etc/caddy/sites/admin.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/admin.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

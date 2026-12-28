```bash
grep -n '19999' /etc/caddy/sites/dashboard.caddy
sed -i 's|19999|8599|g' /etc/caddy/sites/dashboard.caddy
cat /etc/caddy/sites/dashboard.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/dashboard.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

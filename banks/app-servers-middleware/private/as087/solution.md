```bash
grep -n '19999' /etc/caddy/sites/auth.caddy
sed -i 's|19999|8587|g' /etc/caddy/sites/auth.caddy
cat /etc/caddy/sites/auth.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/auth.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/caddy/sites/finance.caddy
sed -i 's|19999|8609|g' /etc/caddy/sites/finance.caddy
cat /etc/caddy/sites/finance.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/finance.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/caddy/sites/accounts.caddy
sed -i 's|19999|8581|g' /etc/caddy/sites/accounts.caddy
cat /etc/caddy/sites/accounts.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/accounts.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

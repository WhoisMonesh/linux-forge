```bash
grep -n '19999' /etc/caddy/sites/graphql.caddy
sed -i 's|19999|8616|g' /etc/caddy/sites/graphql.caddy
cat /etc/caddy/sites/graphql.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/graphql.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/caddy/sites/cart.caddy
sed -i 's|19999|8591|g' /etc/caddy/sites/cart.caddy
cat /etc/caddy/sites/cart.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/cart.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

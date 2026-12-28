```bash
grep -n '19999' /etc/caddy/sites/checkout.caddy
sed -i 's|19999|8595|g' /etc/caddy/sites/checkout.caddy
cat /etc/caddy/sites/checkout.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/checkout.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

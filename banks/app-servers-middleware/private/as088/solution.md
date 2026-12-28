```bash
grep -n '19999' /etc/caddy/sites/billing.caddy
sed -i 's|19999|8588|g' /etc/caddy/sites/billing.caddy
cat /etc/caddy/sites/billing.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/billing.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

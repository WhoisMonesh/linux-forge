```bash
grep -n '19999' /etc/caddy/sites/erp.caddy
sed -i 's|19999|8604|g' /etc/caddy/sites/erp.caddy
cat /etc/caddy/sites/erp.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/erp.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

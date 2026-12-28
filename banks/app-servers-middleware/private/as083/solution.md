```bash
grep -n '19999' /etc/caddy/sites/analytics.caddy
sed -i 's|19999|8583|g' /etc/caddy/sites/analytics.caddy
cat /etc/caddy/sites/analytics.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/analytics.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

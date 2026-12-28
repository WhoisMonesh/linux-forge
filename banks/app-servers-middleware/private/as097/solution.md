```bash
grep -n '19999' /etc/caddy/sites/config.caddy
sed -i 's|19999|8597|g' /etc/caddy/sites/config.caddy
cat /etc/caddy/sites/config.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/config.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

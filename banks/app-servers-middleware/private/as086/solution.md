```bash
grep -n '19999' /etc/caddy/sites/audit.caddy
sed -i 's|19999|8586|g' /etc/caddy/sites/audit.caddy
cat /etc/caddy/sites/audit.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/audit.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/caddy/sites/downloads.caddy
sed -i 's|19999|8602|g' /etc/caddy/sites/downloads.caddy
cat /etc/caddy/sites/downloads.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/downloads.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

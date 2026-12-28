```bash
grep -n '19999' /etc/caddy/sites/files.caddy
sed -i 's|19999|8608|g' /etc/caddy/sites/files.caddy
cat /etc/caddy/sites/files.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/files.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

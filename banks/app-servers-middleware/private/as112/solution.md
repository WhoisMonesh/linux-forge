```bash
grep -n '19999' /etc/caddy/sites/forum.caddy
sed -i 's|19999|8612|g' /etc/caddy/sites/forum.caddy
cat /etc/caddy/sites/forum.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/forum.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

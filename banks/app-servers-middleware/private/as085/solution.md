```bash
grep -n '19999' /etc/caddy/sites/assets.caddy
sed -i 's|19999|8585|g' /etc/caddy/sites/assets.caddy
cat /etc/caddy/sites/assets.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/assets.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

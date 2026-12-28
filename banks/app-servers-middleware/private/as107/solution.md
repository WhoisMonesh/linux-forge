```bash
grep -n '19999' /etc/caddy/sites/feed.caddy
sed -i 's|19999|8607|g' /etc/caddy/sites/feed.caddy
cat /etc/caddy/sites/feed.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/feed.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

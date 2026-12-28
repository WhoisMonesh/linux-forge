```bash
grep -n '19999' /etc/caddy/sites/blog.caddy
sed -i 's|19999|8589|g' /etc/caddy/sites/blog.caddy
cat /etc/caddy/sites/blog.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/blog.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

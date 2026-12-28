```bash
grep -n '19999' /etc/caddy/sites/chat.caddy
sed -i 's|19999|8594|g' /etc/caddy/sites/chat.caddy
cat /etc/caddy/sites/chat.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/chat.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

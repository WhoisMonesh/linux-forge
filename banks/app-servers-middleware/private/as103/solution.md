```bash
grep -n '19999' /etc/caddy/sites/email.caddy
sed -i 's|19999|8603|g' /etc/caddy/sites/email.caddy
cat /etc/caddy/sites/email.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/email.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

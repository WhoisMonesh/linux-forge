```bash
grep -n '19999' /etc/caddy/sites/fraud.caddy
sed -i 's|19999|8613|g' /etc/caddy/sites/fraud.caddy
cat /etc/caddy/sites/fraud.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/fraud.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

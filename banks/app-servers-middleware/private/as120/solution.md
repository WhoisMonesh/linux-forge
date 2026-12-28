```bash
grep -n '19999' /etc/caddy/sites/identity.caddy
sed -i 's|19999|8620|g' /etc/caddy/sites/identity.caddy
cat /etc/caddy/sites/identity.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/identity.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

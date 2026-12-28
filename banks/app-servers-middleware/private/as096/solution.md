```bash
grep -n '19999' /etc/caddy/sites/cms.caddy
sed -i 's|19999|8596|g' /etc/caddy/sites/cms.caddy
cat /etc/caddy/sites/cms.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/cms.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

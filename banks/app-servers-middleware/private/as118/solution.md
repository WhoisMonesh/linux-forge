```bash
grep -n '19999' /etc/caddy/sites/helpdesk.caddy
sed -i 's|19999|8618|g' /etc/caddy/sites/helpdesk.caddy
cat /etc/caddy/sites/helpdesk.caddy
```

**Root cause & fix:** The pre-staged file `/etc/caddy/sites/helpdesk.caddy` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

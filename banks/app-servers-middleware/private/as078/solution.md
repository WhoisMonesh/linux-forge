```bash
grep -n '19999' /etc/traefik/dynamic/helpdesk.yml
sed -i 's|19999|8578|g' /etc/traefik/dynamic/helpdesk.yml
cat /etc/traefik/dynamic/helpdesk.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/helpdesk.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/traefik/dynamic/events.yml
sed -i 's|19999|8565|g' /etc/traefik/dynamic/events.yml
cat /etc/traefik/dynamic/events.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/events.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

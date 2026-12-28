```bash
grep -n '19999' /etc/traefik/dynamic/dashboard.yml
sed -i 's|19999|8559|g' /etc/traefik/dynamic/dashboard.yml
cat /etc/traefik/dynamic/dashboard.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/dashboard.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

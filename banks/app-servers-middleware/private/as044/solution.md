```bash
grep -n '19999' /etc/traefik/dynamic/api.yml
sed -i 's|19999|8544|g' /etc/traefik/dynamic/api.yml
cat /etc/traefik/dynamic/api.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/api.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

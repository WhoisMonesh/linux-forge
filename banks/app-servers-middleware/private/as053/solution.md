```bash
grep -n '19999' /etc/traefik/dynamic/cdn.yml
sed -i 's|19999|8553|g' /etc/traefik/dynamic/cdn.yml
cat /etc/traefik/dynamic/cdn.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/cdn.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

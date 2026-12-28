```bash
grep -n '19999' /etc/traefik/dynamic/identity.yml
sed -i 's|19999|8580|g' /etc/traefik/dynamic/identity.yml
cat /etc/traefik/dynamic/identity.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/identity.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

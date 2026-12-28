```bash
grep -n '19999' /etc/traefik/dynamic/auth.yml
sed -i 's|19999|8547|g' /etc/traefik/dynamic/auth.yml
cat /etc/traefik/dynamic/auth.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/auth.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/traefik/dynamic/email.yml
sed -i 's|19999|8563|g' /etc/traefik/dynamic/email.yml
cat /etc/traefik/dynamic/email.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/email.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

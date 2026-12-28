```bash
grep -n '19999' /etc/traefik/dynamic/accounts.yml
sed -i 's|19999|8541|g' /etc/traefik/dynamic/accounts.yml
cat /etc/traefik/dynamic/accounts.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/accounts.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/traefik/dynamic/gateway.yml
sed -i 's|19999|8574|g' /etc/traefik/dynamic/gateway.yml
cat /etc/traefik/dynamic/gateway.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/gateway.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

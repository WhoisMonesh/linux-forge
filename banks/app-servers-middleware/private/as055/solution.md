```bash
grep -n '19999' /etc/traefik/dynamic/checkout.yml
sed -i 's|19999|8555|g' /etc/traefik/dynamic/checkout.yml
cat /etc/traefik/dynamic/checkout.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/checkout.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

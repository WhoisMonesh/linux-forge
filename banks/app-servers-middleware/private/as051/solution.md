```bash
grep -n '19999' /etc/traefik/dynamic/cart.yml
sed -i 's|19999|8551|g' /etc/traefik/dynamic/cart.yml
cat /etc/traefik/dynamic/cart.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/cart.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

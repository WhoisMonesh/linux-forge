```bash
grep -n '19999' /etc/traefik/dynamic/assets.yml
sed -i 's|19999|8545|g' /etc/traefik/dynamic/assets.yml
cat /etc/traefik/dynamic/assets.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/assets.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

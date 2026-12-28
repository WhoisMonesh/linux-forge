```bash
grep -n '19999' /etc/traefik/dynamic/graphql.yml
sed -i 's|19999|8576|g' /etc/traefik/dynamic/graphql.yml
cat /etc/traefik/dynamic/graphql.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/graphql.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

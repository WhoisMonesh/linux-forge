```bash
grep -n '19999' /etc/traefik/dynamic/admin.yml
sed -i 's|19999|8542|g' /etc/traefik/dynamic/admin.yml
cat /etc/traefik/dynamic/admin.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/admin.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

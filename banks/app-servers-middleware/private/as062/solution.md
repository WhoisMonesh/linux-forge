```bash
grep -n '19999' /etc/traefik/dynamic/downloads.yml
sed -i 's|19999|8562|g' /etc/traefik/dynamic/downloads.yml
cat /etc/traefik/dynamic/downloads.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/downloads.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

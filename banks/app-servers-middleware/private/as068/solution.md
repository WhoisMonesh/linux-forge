```bash
grep -n '19999' /etc/traefik/dynamic/files.yml
sed -i 's|19999|8568|g' /etc/traefik/dynamic/files.yml
cat /etc/traefik/dynamic/files.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/files.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

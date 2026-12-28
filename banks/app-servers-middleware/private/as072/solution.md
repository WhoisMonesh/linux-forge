```bash
grep -n '19999' /etc/traefik/dynamic/forum.yml
sed -i 's|19999|8572|g' /etc/traefik/dynamic/forum.yml
cat /etc/traefik/dynamic/forum.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/forum.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

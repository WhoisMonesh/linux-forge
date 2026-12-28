```bash
grep -n '19999' /etc/traefik/dynamic/feed.yml
sed -i 's|19999|8567|g' /etc/traefik/dynamic/feed.yml
cat /etc/traefik/dynamic/feed.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/feed.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

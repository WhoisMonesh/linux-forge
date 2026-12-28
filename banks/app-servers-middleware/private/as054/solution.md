```bash
grep -n '19999' /etc/traefik/dynamic/chat.yml
sed -i 's|19999|8554|g' /etc/traefik/dynamic/chat.yml
cat /etc/traefik/dynamic/chat.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/chat.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

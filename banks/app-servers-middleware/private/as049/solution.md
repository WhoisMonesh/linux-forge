```bash
grep -n '19999' /etc/traefik/dynamic/blog.yml
sed -i 's|19999|8549|g' /etc/traefik/dynamic/blog.yml
cat /etc/traefik/dynamic/blog.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/blog.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

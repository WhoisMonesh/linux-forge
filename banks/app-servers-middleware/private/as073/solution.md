```bash
grep -n '19999' /etc/traefik/dynamic/fraud.yml
sed -i 's|19999|8573|g' /etc/traefik/dynamic/fraud.yml
cat /etc/traefik/dynamic/fraud.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/fraud.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

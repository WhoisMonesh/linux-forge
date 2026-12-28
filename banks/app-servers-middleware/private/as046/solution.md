```bash
grep -n '19999' /etc/traefik/dynamic/audit.yml
sed -i 's|19999|8546|g' /etc/traefik/dynamic/audit.yml
cat /etc/traefik/dynamic/audit.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/audit.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

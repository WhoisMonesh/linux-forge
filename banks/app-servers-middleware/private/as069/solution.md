```bash
grep -n '19999' /etc/traefik/dynamic/finance.yml
sed -i 's|19999|8569|g' /etc/traefik/dynamic/finance.yml
cat /etc/traefik/dynamic/finance.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/finance.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n '19999' /etc/traefik/dynamic/analytics.yml
sed -i 's|19999|8543|g' /etc/traefik/dynamic/analytics.yml
cat /etc/traefik/dynamic/analytics.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/analytics.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

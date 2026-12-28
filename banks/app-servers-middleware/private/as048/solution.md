```bash
grep -n '19999' /etc/traefik/dynamic/billing.yml
sed -i 's|19999|8548|g' /etc/traefik/dynamic/billing.yml
cat /etc/traefik/dynamic/billing.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/billing.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

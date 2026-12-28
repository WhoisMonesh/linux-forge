```bash
grep -n '19999' /etc/traefik/dynamic/cms.yml
sed -i 's|19999|8556|g' /etc/traefik/dynamic/cms.yml
cat /etc/traefik/dynamic/cms.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/cms.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

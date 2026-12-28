```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/traefik-gw/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM traefik:v3.1|g' /opt/dockerfiles/traefik-gw/Dockerfile
head -n 20 /opt/dockerfiles/traefik-gw/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/traefik-gw/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

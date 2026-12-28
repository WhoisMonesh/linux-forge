```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/redis-custom/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM redis:7-alpine|g' /opt/dockerfiles/redis-custom/Dockerfile
head -n 20 /opt/dockerfiles/redis-custom/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/redis-custom/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

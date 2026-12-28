```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/postgres-ext/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM postgres:16-alpine|g' /opt/dockerfiles/postgres-ext/Dockerfile
head -n 20 /opt/dockerfiles/postgres-ext/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/postgres-ext/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

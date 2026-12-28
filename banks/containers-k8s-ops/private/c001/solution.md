```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/go-api/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM golang:1.23-alpine|g' /opt/dockerfiles/go-api/Dockerfile
head -n 20 /opt/dockerfiles/go-api/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/go-api/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

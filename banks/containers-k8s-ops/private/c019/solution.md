```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/alpine-tools/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM alpine:3.20|g' /opt/dockerfiles/alpine-tools/Dockerfile
head -n 20 /opt/dockerfiles/alpine-tools/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/alpine-tools/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

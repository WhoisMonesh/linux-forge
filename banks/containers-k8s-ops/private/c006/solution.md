```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/nginx-static/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM nginx:1.27-alpine|g' /opt/dockerfiles/nginx-static/Dockerfile
head -n 20 /opt/dockerfiles/nginx-static/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/nginx-static/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/node-web/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM node:22-alpine|g' /opt/dockerfiles/node-web/Dockerfile
head -n 20 /opt/dockerfiles/node-web/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/node-web/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

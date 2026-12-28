```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/python-api/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM python:3.12-slim|g' /opt/dockerfiles/python-api/Dockerfile
head -n 20 /opt/dockerfiles/python-api/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/python-api/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

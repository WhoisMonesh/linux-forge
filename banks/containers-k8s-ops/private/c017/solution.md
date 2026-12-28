```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/haproxy-lb/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM haproxy:3.0-alpine|g' /opt/dockerfiles/haproxy-lb/Dockerfile
head -n 20 /opt/dockerfiles/haproxy-lb/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/haproxy-lb/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.

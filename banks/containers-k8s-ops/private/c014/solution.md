```bash
mkdir -p /opt/dockerfiles/postgres-ext
cat <<'EOF' > /opt/dockerfiles/postgres-ext/Dockerfile
FROM postgres:16-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

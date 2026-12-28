```bash
mkdir -p /opt/dockerfiles/redis-custom
cat <<'EOF' > /opt/dockerfiles/redis-custom/Dockerfile
FROM redis:7-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

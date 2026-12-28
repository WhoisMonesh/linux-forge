```bash
mkdir -p /opt/dockerfiles/nginx-static
cat <<'EOF' > /opt/dockerfiles/nginx-static/Dockerfile
FROM nginx:1.27-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

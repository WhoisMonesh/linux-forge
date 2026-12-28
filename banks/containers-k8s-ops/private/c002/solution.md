```bash
mkdir -p /opt/dockerfiles/node-web
cat <<'EOF' > /opt/dockerfiles/node-web/Dockerfile
FROM node:22-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

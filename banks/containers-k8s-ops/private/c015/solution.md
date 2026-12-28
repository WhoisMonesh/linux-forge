```bash
mkdir -p /opt/dockerfiles/caddy-edge
cat <<'EOF' > /opt/dockerfiles/caddy-edge/Dockerfile
FROM caddy:2.8-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

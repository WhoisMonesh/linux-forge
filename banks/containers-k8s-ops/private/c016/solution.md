```bash
mkdir -p /opt/dockerfiles/traefik-gw
cat <<'EOF' > /opt/dockerfiles/traefik-gw/Dockerfile
FROM traefik:v3.1
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

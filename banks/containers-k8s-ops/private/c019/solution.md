```bash
mkdir -p /opt/dockerfiles/alpine-tools
cat <<'EOF' > /opt/dockerfiles/alpine-tools/Dockerfile
FROM alpine:3.20
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

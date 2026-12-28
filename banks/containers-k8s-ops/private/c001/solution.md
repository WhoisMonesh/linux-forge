```bash
mkdir -p /opt/dockerfiles/go-api
cat <<'EOF' > /opt/dockerfiles/go-api/Dockerfile
FROM golang:1.23-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

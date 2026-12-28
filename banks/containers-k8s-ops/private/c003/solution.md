```bash
mkdir -p /opt/dockerfiles/python-api
cat <<'EOF' > /opt/dockerfiles/python-api/Dockerfile
FROM python:3.12-slim
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

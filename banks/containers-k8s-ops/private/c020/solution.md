```bash
mkdir -p /opt/dockerfiles/ubuntu-ci
cat <<'EOF' > /opt/dockerfiles/ubuntu-ci/Dockerfile
FROM ubuntu:24.04
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

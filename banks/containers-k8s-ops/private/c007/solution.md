```bash
mkdir -p /opt/dockerfiles/ruby-worker
cat <<'EOF' > /opt/dockerfiles/ruby-worker/Dockerfile
FROM ruby:3.3-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

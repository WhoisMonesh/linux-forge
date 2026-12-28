```bash
mkdir -p /opt/dockerfiles/haproxy-lb
cat <<'EOF' > /opt/dockerfiles/haproxy-lb/Dockerfile
FROM haproxy:3.0-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

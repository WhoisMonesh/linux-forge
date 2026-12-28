```bash
mkdir -p /opt/dockerfiles/memcached
cat <<'EOF' > /opt/dockerfiles/memcached/Dockerfile
FROM memcached:1.6-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

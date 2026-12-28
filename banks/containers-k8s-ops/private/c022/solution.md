```bash
mkdir -p /opt/dockerfiles/vector-log
cat <<'EOF' > /opt/dockerfiles/vector-log/Dockerfile
FROM timberio/vector:0.41
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

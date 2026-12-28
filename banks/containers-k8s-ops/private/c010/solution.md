```bash
mkdir -p /opt/dockerfiles/fluentbit
cat <<'EOF' > /opt/dockerfiles/fluentbit/Dockerfile
FROM fluent/fluent-bit:3.1
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

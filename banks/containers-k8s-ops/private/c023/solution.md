```bash
mkdir -p /opt/dockerfiles/nats-broker
cat <<'EOF' > /opt/dockerfiles/nats-broker/Dockerfile
FROM nats:2.10-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

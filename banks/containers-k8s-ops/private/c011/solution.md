```bash
mkdir -p /opt/dockerfiles/prom-custom
cat <<'EOF' > /opt/dockerfiles/prom-custom/Dockerfile
FROM prom/prometheus:v2.54.0
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

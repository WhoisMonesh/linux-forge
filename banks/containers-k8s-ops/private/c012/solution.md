```bash
mkdir -p /opt/dockerfiles/grafana-custom
cat <<'EOF' > /opt/dockerfiles/grafana-custom/Dockerfile
FROM grafana/grafana:11.2.0
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```

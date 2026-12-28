```bash
mkdir -p /opt/compose/prom-grafana
cat <<'EOF' > /opt/compose/prom-grafana/docker-compose.yml
services:
  prom-grafana:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

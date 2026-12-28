```bash
mkdir -p /opt/compose/elastic-kibana
cat <<'EOF' > /opt/compose/elastic-kibana/docker-compose.yml
services:
  elastic-kibana:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

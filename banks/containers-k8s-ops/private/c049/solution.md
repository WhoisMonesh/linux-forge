```bash
mkdir -p /opt/compose/caddy-api
cat <<'EOF' > /opt/compose/caddy-api/docker-compose.yml
services:
  caddy-api:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

```bash
mkdir -p /opt/compose/api-redis
cat <<'EOF' > /opt/compose/api-redis/docker-compose.yml
services:
  api-redis:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

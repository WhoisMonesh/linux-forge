```bash
mkdir -p /opt/compose/web-nginx
cat <<'EOF' > /opt/compose/web-nginx/docker-compose.yml
services:
  web-nginx:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

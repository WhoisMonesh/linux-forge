```bash
mkdir -p /opt/compose/next-fastapi
cat <<'EOF' > /opt/compose/next-fastapi/docker-compose.yml
services:
  next-fastapi:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

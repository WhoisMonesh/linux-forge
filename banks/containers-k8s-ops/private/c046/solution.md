```bash
mkdir -p /opt/compose/mongo-express
cat <<'EOF' > /opt/compose/mongo-express/docker-compose.yml
services:
  mongo-express:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

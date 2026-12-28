```bash
mkdir -p /opt/compose/nats-box
cat <<'EOF' > /opt/compose/nats-box/docker-compose.yml
services:
  nats-box:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

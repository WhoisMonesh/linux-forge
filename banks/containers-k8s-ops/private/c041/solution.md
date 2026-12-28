```bash
mkdir -p /opt/compose/traefik-whoami
cat <<'EOF' > /opt/compose/traefik-whoami/docker-compose.yml
services:
  traefik-whoami:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

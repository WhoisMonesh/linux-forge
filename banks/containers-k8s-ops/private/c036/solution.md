```bash
mkdir -p /opt/compose/harbor-proxy
cat <<'EOF' > /opt/compose/harbor-proxy/docker-compose.yml
services:
  harbor-proxy:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

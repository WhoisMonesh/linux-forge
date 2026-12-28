```bash
mkdir -p /opt/compose/tempo-otel
cat <<'EOF' > /opt/compose/tempo-otel/docker-compose.yml
services:
  tempo-otel:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

```bash
mkdir -p /opt/compose/jaeger-all
cat <<'EOF' > /opt/compose/jaeger-all/docker-compose.yml
services:
  jaeger-all:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

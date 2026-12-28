```bash
mkdir -p /opt/compose/sentry-redis
cat <<'EOF' > /opt/compose/sentry-redis/docker-compose.yml
services:
  sentry-redis:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

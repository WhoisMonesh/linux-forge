```bash
mkdir -p /opt/compose/loki-promtail
cat <<'EOF' > /opt/compose/loki-promtail/docker-compose.yml
services:
  loki-promtail:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

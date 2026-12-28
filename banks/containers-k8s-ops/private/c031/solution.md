```bash
mkdir -p /opt/compose/kafka-zk
cat <<'EOF' > /opt/compose/kafka-zk/docker-compose.yml
services:
  kafka-zk:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

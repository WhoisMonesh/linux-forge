```bash
mkdir -p /opt/compose/rabbit-mgmt
cat <<'EOF' > /opt/compose/rabbit-mgmt/docker-compose.yml
services:
  rabbit-mgmt:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

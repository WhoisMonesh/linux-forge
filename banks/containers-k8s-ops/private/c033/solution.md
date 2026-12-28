```bash
mkdir -p /opt/compose/vault-consul
cat <<'EOF' > /opt/compose/vault-consul/docker-compose.yml
services:
  vault-consul:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

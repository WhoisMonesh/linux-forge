```bash
mkdir -p /opt/compose/pg-pgadmin
cat <<'EOF' > /opt/compose/pg-pgadmin/docker-compose.yml
services:
  pg-pgadmin:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

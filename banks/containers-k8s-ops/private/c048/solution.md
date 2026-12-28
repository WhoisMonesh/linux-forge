```bash
mkdir -p /opt/compose/wordpress-mariadb
cat <<'EOF' > /opt/compose/wordpress-mariadb/docker-compose.yml
services:
  wordpress-mariadb:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

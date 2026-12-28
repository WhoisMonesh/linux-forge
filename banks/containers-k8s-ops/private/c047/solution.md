```bash
mkdir -p /opt/compose/mysql-adminer
cat <<'EOF' > /opt/compose/mysql-adminer/docker-compose.yml
services:
  mysql-adminer:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

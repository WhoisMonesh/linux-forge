```bash
mkdir -p /opt/compose/sonar-db
cat <<'EOF' > /opt/compose/sonar-db/docker-compose.yml
services:
  sonar-db:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

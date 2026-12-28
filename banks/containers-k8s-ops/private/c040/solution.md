```bash
mkdir -p /opt/compose/keycloak-pg
cat <<'EOF' > /opt/compose/keycloak-pg/docker-compose.yml
services:
  keycloak-pg:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```

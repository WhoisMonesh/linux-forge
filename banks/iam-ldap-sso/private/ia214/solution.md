```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/db.json
{"clientId":"db-app","protocol":"openid-connect","publicClient":false}
EOF
```

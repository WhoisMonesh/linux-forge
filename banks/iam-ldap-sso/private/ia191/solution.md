```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/app.json
{"clientId":"app-app","protocol":"openid-connect","publicClient":false}
EOF
```

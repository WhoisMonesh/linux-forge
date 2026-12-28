```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/api.json
{"clientId":"api-app","protocol":"openid-connect","publicClient":false}
EOF
```

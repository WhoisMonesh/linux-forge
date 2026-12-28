```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/auto.json
{"clientId":"auto-app","protocol":"openid-connect","publicClient":false}
EOF
```

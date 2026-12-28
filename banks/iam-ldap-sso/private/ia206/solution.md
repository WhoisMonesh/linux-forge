```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/chat.json
{"clientId":"chat-app","protocol":"openid-connect","publicClient":false}
EOF
```

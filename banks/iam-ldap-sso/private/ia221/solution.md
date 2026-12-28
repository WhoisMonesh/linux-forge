```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/fed.json
{"clientId":"fed-app","protocol":"openid-connect","publicClient":false}
EOF
```

```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/data.json
{"clientId":"data-app","protocol":"openid-connect","publicClient":false}
EOF
```

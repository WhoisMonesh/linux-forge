```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/gw.json
{"clientId":"gw-app","protocol":"openid-connect","publicClient":false}
EOF
```

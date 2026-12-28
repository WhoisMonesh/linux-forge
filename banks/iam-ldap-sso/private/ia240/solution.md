```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/inv.json
{"clientId":"inv-app","protocol":"openid-connect","publicClient":false}
EOF
```

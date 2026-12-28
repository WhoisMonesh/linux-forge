```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/ing.json
{"clientId":"ing-app","protocol":"openid-connect","publicClient":false}
EOF
```

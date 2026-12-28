```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/bak.json
{"clientId":"bak-app","protocol":"openid-connect","publicClient":false}
EOF
```

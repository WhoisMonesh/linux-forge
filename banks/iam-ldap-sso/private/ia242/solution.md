```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/key.json
{"clientId":"key-app","protocol":"openid-connect","publicClient":false}
EOF
```

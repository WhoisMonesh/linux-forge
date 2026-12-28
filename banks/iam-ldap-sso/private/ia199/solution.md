```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/boot.json
{"clientId":"boot-app","protocol":"openid-connect","publicClient":false}
EOF
```

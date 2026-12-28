```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/idx.json
{"clientId":"idx-app","protocol":"openid-connect","publicClient":false}
EOF
```

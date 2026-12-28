```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/auth.json
{"clientId":"auth-app","protocol":"openid-connect","publicClient":false}
EOF
```

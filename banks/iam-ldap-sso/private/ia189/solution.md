```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/alert.json
{"clientId":"alert-app","protocol":"openid-connect","publicClient":false}
EOF
```

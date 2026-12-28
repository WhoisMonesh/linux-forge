```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/kiosk.json
{"clientId":"kiosk-app","protocol":"openid-connect","publicClient":false}
EOF
```

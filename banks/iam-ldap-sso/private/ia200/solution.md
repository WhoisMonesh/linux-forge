```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/bus.json
{"clientId":"bus-app","protocol":"openid-connect","publicClient":false}
EOF
```

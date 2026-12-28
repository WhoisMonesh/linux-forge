```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/flow.json
{"clientId":"flow-app","protocol":"openid-connect","publicClient":false}
EOF
```

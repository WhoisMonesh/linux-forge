```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/core.json
{"clientId":"core-app","protocol":"openid-connect","publicClient":false}
EOF
```

```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cdn.json
{"clientId":"cdn-app","protocol":"openid-connect","publicClient":false}
EOF
```

```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/hook.json
{"clientId":"hook-app","protocol":"openid-connect","publicClient":false}
EOF
```

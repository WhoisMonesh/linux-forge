```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/log.json
{"clientId":"log-app","protocol":"openid-connect","publicClient":false}
EOF
```

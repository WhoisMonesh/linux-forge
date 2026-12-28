```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/etl.json
{"clientId":"etl-app","protocol":"openid-connect","publicClient":false}
EOF
```

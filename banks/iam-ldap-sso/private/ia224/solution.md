```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/flag.json
{"clientId":"flag-app","protocol":"openid-connect","publicClient":false}
EOF
```

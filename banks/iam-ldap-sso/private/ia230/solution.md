```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/gql.json
{"clientId":"gql-app","protocol":"openid-connect","publicClient":false}
EOF
```

```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cache.json
{"clientId":"cache-app","protocol":"openid-connect","publicClient":false}
EOF
```

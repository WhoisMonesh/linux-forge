```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/geo.json
{"clientId":"geo-app","protocol":"openid-connect","publicClient":false}
EOF
```

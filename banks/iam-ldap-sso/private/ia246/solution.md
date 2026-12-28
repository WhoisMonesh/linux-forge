```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/map.json
{"clientId":"map-app","protocol":"openid-connect","publicClient":false}
EOF
```

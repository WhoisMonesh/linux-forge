```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/edge.json
{"clientId":"edge-app","protocol":"openid-connect","publicClient":false}
EOF
```

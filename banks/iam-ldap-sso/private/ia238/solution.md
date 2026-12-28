```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/img.json
{"clientId":"img-app","protocol":"openid-connect","publicClient":false}
EOF
```

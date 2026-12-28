```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/adm.json
{"clientId":"adm-app","protocol":"openid-connect","publicClient":false}
EOF
```

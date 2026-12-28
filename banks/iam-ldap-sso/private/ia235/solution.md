```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/hr.json
{"clientId":"hr-app","protocol":"openid-connect","publicClient":false}
EOF
```

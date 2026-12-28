```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/crm.json
{"clientId":"crm-app","protocol":"openid-connect","publicClient":false}
EOF
```

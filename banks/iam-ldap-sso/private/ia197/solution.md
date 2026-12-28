```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/bill.json
{"clientId":"bill-app","protocol":"openid-connect","publicClient":false}
EOF
```

```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/calc.json
{"clientId":"calc-app","protocol":"openid-connect","publicClient":false}
EOF
```

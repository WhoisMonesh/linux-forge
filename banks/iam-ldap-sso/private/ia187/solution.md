```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/acct.json
{"clientId":"acct-app","protocol":"openid-connect","publicClient":false}
EOF
```

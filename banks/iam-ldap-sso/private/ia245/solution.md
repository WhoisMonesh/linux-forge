```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/mail.json
{"clientId":"mail-app","protocol":"openid-connect","publicClient":false}
EOF
```

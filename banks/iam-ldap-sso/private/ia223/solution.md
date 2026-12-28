```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/fin.json
{"clientId":"fin-app","protocol":"openid-connect","publicClient":false}
EOF
```

```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/file.json
{"clientId":"file-app","protocol":"openid-connect","publicClient":false}
EOF
```

```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/form.json
{"clientId":"form-app","protocol":"openid-connect","publicClient":false}
EOF
```

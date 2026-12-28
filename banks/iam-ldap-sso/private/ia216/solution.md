```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/docs.json
{"clientId":"docs-app","protocol":"openid-connect","publicClient":false}
EOF
```

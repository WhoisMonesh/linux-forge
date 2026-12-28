```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cert.json
{"clientId":"cert-app","protocol":"openid-connect","publicClient":false}
EOF
```

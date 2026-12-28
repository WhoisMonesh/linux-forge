```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/fw.json
{"clientId":"fw-app","protocol":"openid-connect","publicClient":false}
EOF
```

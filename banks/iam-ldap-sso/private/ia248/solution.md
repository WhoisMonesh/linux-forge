```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/meta.json
{"clientId":"meta-app","protocol":"openid-connect","publicClient":false}
EOF
```

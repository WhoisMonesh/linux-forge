```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/batch.json
{"clientId":"batch-app","protocol":"openid-connect","publicClient":false}
EOF
```

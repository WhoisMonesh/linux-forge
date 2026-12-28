```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/blob.json
{"clientId":"blob-app","protocol":"openid-connect","publicClient":false}
EOF
```

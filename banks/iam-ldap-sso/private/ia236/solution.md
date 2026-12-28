```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/iam.json
{"clientId":"iam-app","protocol":"openid-connect","publicClient":false}
EOF
```

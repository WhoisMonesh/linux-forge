```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/ci.json
{"clientId":"ci-app","protocol":"openid-connect","publicClient":false}
EOF
```

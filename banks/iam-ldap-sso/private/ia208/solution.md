```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cli.json
{"clientId":"cli-app","protocol":"openid-connect","publicClient":false}
EOF
```

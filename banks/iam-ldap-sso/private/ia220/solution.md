```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/exp.json
{"clientId":"exp-app","protocol":"openid-connect","publicClient":false}
EOF
```

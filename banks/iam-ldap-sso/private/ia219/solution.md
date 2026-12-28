```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/evt.json
{"clientId":"evt-app","protocol":"openid-connect","publicClient":false}
EOF
```

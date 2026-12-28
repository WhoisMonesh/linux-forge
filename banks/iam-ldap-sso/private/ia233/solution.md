```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/ha.json
{"clientId":"ha-app","protocol":"openid-connect","publicClient":false}
EOF
```

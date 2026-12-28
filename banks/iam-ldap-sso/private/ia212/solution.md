```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cron.json
{"clientId":"cron-app","protocol":"openid-connect","publicClient":false}
EOF
```

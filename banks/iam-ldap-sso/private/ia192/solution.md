```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/arch.json
{"clientId":"arch-app","protocol":"openid-connect","publicClient":false}
EOF
```

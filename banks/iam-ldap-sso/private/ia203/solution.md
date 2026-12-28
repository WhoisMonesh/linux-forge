```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cart.json
{"clientId":"cart-app","protocol":"openid-connect","publicClient":false}
EOF
```

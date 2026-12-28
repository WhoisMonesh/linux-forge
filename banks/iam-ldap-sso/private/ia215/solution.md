```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/dns.json
{"clientId":"dns-app","protocol":"openid-connect","publicClient":false}
EOF
```

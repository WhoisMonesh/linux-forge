```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/grpc.json
{"clientId":"grpc-app","protocol":"openid-connect","publicClient":false}
EOF
```

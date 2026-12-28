```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/mesh.json
{"clientId":"mesh-app","protocol":"openid-connect","publicClient":false}
EOF
```

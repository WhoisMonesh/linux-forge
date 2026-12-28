```bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/git.json
{"clientId":"git-app","protocol":"openid-connect","publicClient":false}
EOF
```

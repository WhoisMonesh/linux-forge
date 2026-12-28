```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/tokens.conf
server_tokens off;
EOF
```

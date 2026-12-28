```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/keepalive.conf
keepalive_timeout 65;
EOF
```

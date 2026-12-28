```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/tls.conf
ssl_protocols TLSv1.2 TLSv1.3;
EOF
```

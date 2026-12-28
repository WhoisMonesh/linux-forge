```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/realip.conf
real_ip_header X-Forwarded-For;
EOF
```

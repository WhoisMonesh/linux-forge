```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/upload.conf
client_max_body_size 50m;
EOF
```

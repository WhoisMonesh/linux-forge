```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/proxybuf.conf
proxy_buffer_size 128k;
EOF
```

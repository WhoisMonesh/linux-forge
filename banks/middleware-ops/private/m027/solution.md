```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/oauth-proxy.conf
server {
    listen 80;
    server_name oauth-proxy.internal;
    location / { proxy_pass http://127.0.0.1:8126; }
}
EOF
ln -sfn /etc/nginx/sites-available/oauth-proxy.conf /etc/nginx/sites-enabled/oauth-proxy.conf
```

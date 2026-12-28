```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/auth-api.conf
server {
    listen 80;
    server_name auth-api.internal;
    location / { proxy_pass http://127.0.0.1:8103; }
}
EOF
ln -sfn /etc/nginx/sites-available/auth-api.conf /etc/nginx/sites-enabled/auth-api.conf
```

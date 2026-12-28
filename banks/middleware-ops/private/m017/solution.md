```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/chat-api.conf
server {
    listen 80;
    server_name chat-api.internal;
    location / { proxy_pass http://127.0.0.1:8116; }
}
EOF
ln -sfn /etc/nginx/sites-available/chat-api.conf /etc/nginx/sites-enabled/chat-api.conf
```

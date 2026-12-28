```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/profile-api.conf
server {
    listen 80;
    server_name profile-api.internal;
    location / { proxy_pass http://127.0.0.1:8111; }
}
EOF
ln -sfn /etc/nginx/sites-available/profile-api.conf /etc/nginx/sites-enabled/profile-api.conf
```

```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/email-worker.conf
server {
    listen 80;
    server_name email-worker.internal;
    location / { proxy_pass http://127.0.0.1:8129; }
}
EOF
ln -sfn /etc/nginx/sites-available/email-worker.conf /etc/nginx/sites-enabled/email-worker.conf
```

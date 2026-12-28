```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/grpc-edge.conf
server {
    listen 80;
    server_name grpc-edge.internal;
    location / { proxy_pass http://127.0.0.1:8125; }
}
EOF
ln -sfn /etc/nginx/sites-available/grpc-edge.conf /etc/nginx/sites-enabled/grpc-edge.conf
```

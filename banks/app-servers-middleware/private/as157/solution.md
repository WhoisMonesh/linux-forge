```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/grpc.py
bind = "127.0.0.1:8657"
workers = 4
timeout = 60
accesslog = "/var/log/grpc-gunicorn.log"
EOF
```

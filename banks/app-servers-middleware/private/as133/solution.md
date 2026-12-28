```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/cdn.py
bind = "127.0.0.1:8633"
workers = 4
timeout = 60
accesslog = "/var/log/cdn-gunicorn.log"
EOF
```

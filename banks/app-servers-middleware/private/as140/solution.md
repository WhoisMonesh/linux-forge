```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/data.py
bind = "127.0.0.1:8640"
workers = 4
timeout = 60
accesslog = "/var/log/data-gunicorn.log"
EOF
```

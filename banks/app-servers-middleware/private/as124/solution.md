```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/api.py
bind = "127.0.0.1:8624"
workers = 4
timeout = 60
accesslog = "/var/log/api-gunicorn.log"
EOF
```

```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/dashboard.py
bind = "127.0.0.1:8639"
workers = 4
timeout = 60
accesslog = "/var/log/dashboard-gunicorn.log"
EOF
```

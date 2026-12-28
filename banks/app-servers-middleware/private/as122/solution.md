```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/admin.py
bind = "127.0.0.1:8622"
workers = 4
timeout = 60
accesslog = "/var/log/admin-gunicorn.log"
EOF
```

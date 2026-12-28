```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/auth.py
bind = "127.0.0.1:8627"
workers = 4
timeout = 60
accesslog = "/var/log/auth-gunicorn.log"
EOF
```

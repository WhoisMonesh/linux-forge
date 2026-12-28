```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/downloads.py
bind = "127.0.0.1:8642"
workers = 4
timeout = 60
accesslog = "/var/log/downloads-gunicorn.log"
EOF
```

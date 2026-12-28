```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/events.py
bind = "127.0.0.1:8645"
workers = 4
timeout = 60
accesslog = "/var/log/events-gunicorn.log"
EOF
```

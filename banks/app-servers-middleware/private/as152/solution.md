```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/forum.py
bind = "127.0.0.1:8652"
workers = 4
timeout = 60
accesslog = "/var/log/forum-gunicorn.log"
EOF
```

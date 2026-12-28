```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/feed.py
bind = "127.0.0.1:8647"
workers = 4
timeout = 60
accesslog = "/var/log/feed-gunicorn.log"
EOF
```

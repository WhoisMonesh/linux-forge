```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/chat.py
bind = "127.0.0.1:8634"
workers = 4
timeout = 60
accesslog = "/var/log/chat-gunicorn.log"
EOF
```

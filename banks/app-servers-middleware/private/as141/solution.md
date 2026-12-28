```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/docs.py
bind = "127.0.0.1:8641"
workers = 4
timeout = 60
accesslog = "/var/log/docs-gunicorn.log"
EOF
```

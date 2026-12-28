```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/fraud.py
bind = "127.0.0.1:8653"
workers = 4
timeout = 60
accesslog = "/var/log/fraud-gunicorn.log"
EOF
```

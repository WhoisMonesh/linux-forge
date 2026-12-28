```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/email.py
bind = "127.0.0.1:8643"
workers = 4
timeout = 60
accesslog = "/var/log/email-gunicorn.log"
EOF
```

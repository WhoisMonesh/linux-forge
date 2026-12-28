```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/billing.py
bind = "127.0.0.1:8628"
workers = 4
timeout = 60
accesslog = "/var/log/billing-gunicorn.log"
EOF
```

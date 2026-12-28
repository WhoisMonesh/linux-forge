```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/checkout.py
bind = "127.0.0.1:8635"
workers = 4
timeout = 60
accesslog = "/var/log/checkout-gunicorn.log"
EOF
```

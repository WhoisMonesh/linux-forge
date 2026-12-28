```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/gateway.py
bind = "127.0.0.1:8654"
workers = 4
timeout = 60
accesslog = "/var/log/gateway-gunicorn.log"
EOF
```

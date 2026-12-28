```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/audit.py
bind = "127.0.0.1:8626"
workers = 4
timeout = 60
accesslog = "/var/log/audit-gunicorn.log"
EOF
```

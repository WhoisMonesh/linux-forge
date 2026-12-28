```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/erp.py
bind = "127.0.0.1:8644"
workers = 4
timeout = 60
accesslog = "/var/log/erp-gunicorn.log"
EOF
```

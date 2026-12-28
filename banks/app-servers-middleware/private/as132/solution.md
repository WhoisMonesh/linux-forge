```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/catalog.py
bind = "127.0.0.1:8632"
workers = 4
timeout = 60
accesslog = "/var/log/catalog-gunicorn.log"
EOF
```

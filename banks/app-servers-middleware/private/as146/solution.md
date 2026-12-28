```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/export.py
bind = "127.0.0.1:8646"
workers = 4
timeout = 60
accesslog = "/var/log/export-gunicorn.log"
EOF
```

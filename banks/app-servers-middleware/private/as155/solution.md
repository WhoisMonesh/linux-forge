```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/geo.py
bind = "127.0.0.1:8655"
workers = 4
timeout = 60
accesslog = "/var/log/geo-gunicorn.log"
EOF
```

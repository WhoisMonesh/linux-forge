```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/hr.py
bind = "127.0.0.1:8659"
workers = 4
timeout = 60
accesslog = "/var/log/hr-gunicorn.log"
EOF
```

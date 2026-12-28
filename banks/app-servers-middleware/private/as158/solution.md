```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/helpdesk.py
bind = "127.0.0.1:8658"
workers = 4
timeout = 60
accesslog = "/var/log/helpdesk-gunicorn.log"
EOF
```

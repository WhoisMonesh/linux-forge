```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/crm.py
bind = "127.0.0.1:8638"
workers = 4
timeout = 60
accesslog = "/var/log/crm-gunicorn.log"
EOF
```

```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/identity.py
bind = "127.0.0.1:8660"
workers = 4
timeout = 60
accesslog = "/var/log/identity-gunicorn.log"
EOF
```

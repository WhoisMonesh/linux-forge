```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/accounts.py
bind = "127.0.0.1:8621"
workers = 4
timeout = 60
accesslog = "/var/log/accounts-gunicorn.log"
EOF
```

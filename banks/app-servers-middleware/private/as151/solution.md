```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/forms.py
bind = "127.0.0.1:8651"
workers = 4
timeout = 60
accesslog = "/var/log/forms-gunicorn.log"
EOF
```

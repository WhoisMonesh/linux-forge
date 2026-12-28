```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/assets.py
bind = "127.0.0.1:8625"
workers = 4
timeout = 60
accesslog = "/var/log/assets-gunicorn.log"
EOF
```

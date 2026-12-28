```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/cms.py
bind = "127.0.0.1:8636"
workers = 4
timeout = 60
accesslog = "/var/log/cms-gunicorn.log"
EOF
```

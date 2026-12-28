```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/analytics.py
bind = "127.0.0.1:8623"
workers = 4
timeout = 60
accesslog = "/var/log/analytics-gunicorn.log"
EOF
```

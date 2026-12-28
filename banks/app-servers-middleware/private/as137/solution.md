```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/config.py
bind = "127.0.0.1:8637"
workers = 4
timeout = 60
accesslog = "/var/log/config-gunicorn.log"
EOF
```

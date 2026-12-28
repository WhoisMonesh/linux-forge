```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/files.py
bind = "127.0.0.1:8648"
workers = 4
timeout = 60
accesslog = "/var/log/files-gunicorn.log"
EOF
```

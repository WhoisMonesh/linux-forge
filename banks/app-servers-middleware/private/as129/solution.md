```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/blog.py
bind = "127.0.0.1:8629"
workers = 4
timeout = 60
accesslog = "/var/log/blog-gunicorn.log"
EOF
```

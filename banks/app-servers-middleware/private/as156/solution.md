```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/graphql.py
bind = "127.0.0.1:8656"
workers = 4
timeout = 60
accesslog = "/var/log/graphql-gunicorn.log"
EOF
```

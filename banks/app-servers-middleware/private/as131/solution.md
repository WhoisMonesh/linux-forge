```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/cart.py
bind = "127.0.0.1:8631"
workers = 4
timeout = 60
accesslog = "/var/log/cart-gunicorn.log"
EOF
```

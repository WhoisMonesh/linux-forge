```bash
mkdir -p /etc/gunicorn.d
cat <<'EOF' > /etc/gunicorn.d/booking.py
bind = "127.0.0.1:8630"
workers = 4
timeout = 60
accesslog = "/var/log/booking-gunicorn.log"
EOF
```

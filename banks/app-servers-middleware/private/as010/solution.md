```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/booking.cfg
frontend fe_booking
    bind *:8510
    default_backend be_booking
backend be_booking
    option httpchk GET /healthz
    server s1 127.0.0.1:9510 check
EOF
```

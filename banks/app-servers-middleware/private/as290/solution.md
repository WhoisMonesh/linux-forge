```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/booking.vcl
backend booking_backend {
    .host = "127.0.0.1";
    .port = "8790";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

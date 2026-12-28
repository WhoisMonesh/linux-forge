```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/events.vcl
backend events_backend {
    .host = "127.0.0.1";
    .port = "8805";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

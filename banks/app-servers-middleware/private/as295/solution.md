```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/checkout.vcl
backend checkout_backend {
    .host = "127.0.0.1";
    .port = "8795";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

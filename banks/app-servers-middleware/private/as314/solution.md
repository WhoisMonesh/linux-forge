```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/gateway.vcl
backend gateway_backend {
    .host = "127.0.0.1";
    .port = "8814";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

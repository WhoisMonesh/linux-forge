```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/api.vcl
backend api_backend {
    .host = "127.0.0.1";
    .port = "8784";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/dashboard.vcl
backend dashboard_backend {
    .host = "127.0.0.1";
    .port = "8799";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

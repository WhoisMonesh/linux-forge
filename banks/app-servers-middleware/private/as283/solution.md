```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/analytics.vcl
backend analytics_backend {
    .host = "127.0.0.1";
    .port = "8783";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

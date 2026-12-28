```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/finance.vcl
backend finance_backend {
    .host = "127.0.0.1";
    .port = "8809";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

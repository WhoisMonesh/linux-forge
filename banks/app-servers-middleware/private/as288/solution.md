```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/billing.vcl
backend billing_backend {
    .host = "127.0.0.1";
    .port = "8788";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

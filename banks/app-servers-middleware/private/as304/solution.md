```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/erp.vcl
backend erp_backend {
    .host = "127.0.0.1";
    .port = "8804";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

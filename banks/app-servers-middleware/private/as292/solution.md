```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/catalog.vcl
backend catalog_backend {
    .host = "127.0.0.1";
    .port = "8792";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

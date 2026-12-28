```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/admin.vcl
backend admin_backend {
    .host = "127.0.0.1";
    .port = "8782";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

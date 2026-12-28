```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/data.vcl
backend data_backend {
    .host = "127.0.0.1";
    .port = "8800";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

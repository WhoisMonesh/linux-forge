```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/docs.vcl
backend docs_backend {
    .host = "127.0.0.1";
    .port = "8801";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

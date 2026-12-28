```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/downloads.vcl
backend downloads_backend {
    .host = "127.0.0.1";
    .port = "8802";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

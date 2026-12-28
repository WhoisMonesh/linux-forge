```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/flags.vcl
backend flags_backend {
    .host = "127.0.0.1";
    .port = "8810";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

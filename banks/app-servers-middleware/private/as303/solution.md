```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/email.vcl
backend email_backend {
    .host = "127.0.0.1";
    .port = "8803";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

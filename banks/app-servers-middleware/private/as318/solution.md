```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/helpdesk.vcl
backend helpdesk_backend {
    .host = "127.0.0.1";
    .port = "8818";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/forms.vcl
backend forms_backend {
    .host = "127.0.0.1";
    .port = "8811";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

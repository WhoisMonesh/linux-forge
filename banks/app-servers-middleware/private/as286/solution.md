```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/audit.vcl
backend audit_backend {
    .host = "127.0.0.1";
    .port = "8786";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

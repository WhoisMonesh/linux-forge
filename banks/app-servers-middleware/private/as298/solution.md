```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/crm.vcl
backend crm_backend {
    .host = "127.0.0.1";
    .port = "8798";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

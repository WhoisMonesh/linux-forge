```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/identity.vcl
backend identity_backend {
    .host = "127.0.0.1";
    .port = "8820";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

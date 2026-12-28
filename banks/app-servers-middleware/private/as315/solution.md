```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/geo.vcl
backend geo_backend {
    .host = "127.0.0.1";
    .port = "8815";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

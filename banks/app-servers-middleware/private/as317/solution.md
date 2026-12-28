```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/grpc.vcl
backend grpc_backend {
    .host = "127.0.0.1";
    .port = "8817";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

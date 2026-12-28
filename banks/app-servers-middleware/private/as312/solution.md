```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/forum.vcl
backend forum_backend {
    .host = "127.0.0.1";
    .port = "8812";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

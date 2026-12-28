```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/feed.vcl
backend feed_backend {
    .host = "127.0.0.1";
    .port = "8807";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

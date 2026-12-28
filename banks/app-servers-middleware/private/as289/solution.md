```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/blog.vcl
backend blog_backend {
    .host = "127.0.0.1";
    .port = "8789";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

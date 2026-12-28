```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/cms.vcl
backend cms_backend {
    .host = "127.0.0.1";
    .port = "8796";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

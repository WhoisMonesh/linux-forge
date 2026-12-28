```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/graphql.vcl
backend graphql_backend {
    .host = "127.0.0.1";
    .port = "8816";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

```bash
mkdir -p /etc/varnish/vcl.d
cat <<'EOF' > /etc/varnish/vcl.d/accounts.vcl
backend accounts_backend {
    .host = "127.0.0.1";
    .port = "8781";
    .probe = { .url = "/healthz"; .interval = 5s; }
}
EOF
```

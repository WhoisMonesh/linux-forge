```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/checkout.caddy
checkout.internal {
    reverse_proxy 127.0.0.1:8595
    encode gzip
}
EOF
```

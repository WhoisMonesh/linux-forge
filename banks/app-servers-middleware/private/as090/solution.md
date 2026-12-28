```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/booking.caddy
booking.internal {
    reverse_proxy 127.0.0.1:8590
    encode gzip
}
EOF
```

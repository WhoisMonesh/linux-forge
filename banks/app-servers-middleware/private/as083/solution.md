```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/analytics.caddy
analytics.internal {
    reverse_proxy 127.0.0.1:8583
    encode gzip
}
EOF
```

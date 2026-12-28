```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/grpc.caddy
grpc.internal {
    reverse_proxy 127.0.0.1:8617
    encode gzip
}
EOF
```

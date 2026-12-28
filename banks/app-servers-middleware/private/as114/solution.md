```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/gateway.caddy
gateway.internal {
    reverse_proxy 127.0.0.1:8614
    encode gzip
}
EOF
```

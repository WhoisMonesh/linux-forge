```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/assets.caddy
assets.internal {
    reverse_proxy 127.0.0.1:8585
    encode gzip
}
EOF
```

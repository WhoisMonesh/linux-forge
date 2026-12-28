```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/feed.caddy
feed.internal {
    reverse_proxy 127.0.0.1:8607
    encode gzip
}
EOF
```

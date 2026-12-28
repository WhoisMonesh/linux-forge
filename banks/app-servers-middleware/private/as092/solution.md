```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/catalog.caddy
catalog.internal {
    reverse_proxy 127.0.0.1:8592
    encode gzip
}
EOF
```

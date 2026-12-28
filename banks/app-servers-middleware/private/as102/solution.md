```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/downloads.caddy
downloads.internal {
    reverse_proxy 127.0.0.1:8602
    encode gzip
}
EOF
```
